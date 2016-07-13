From: "Mateusz Czaplinski" <czapkofan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] systemd-bootchart: patch to fix processes graph
Date: Wed, 13 Jul 2016 18:49:02 +0000
Message-ID: <16930.patch.783c1552b352@nixpkgs.nixlore.dev>
In-Reply-To: <16930@nixpkgs.nixlore.dev>
References: <16930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16930/commits/783c1552b3521ef470db130245848b88cc409000
X-GitHub-Login: akavel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/systemd/bootchart-fix-height.patch  | 22 +++++
 .../bootchart-fix-processes-graph.patch       | 95 +++++++++++++++++++
 pkgs/os-specific/linux/systemd/bootchart.nix  |  7 ++
 3 files changed, 124 insertions(+)
 create mode 100644 pkgs/os-specific/linux/systemd/bootchart-fix-height.patch
 create mode 100644 pkgs/os-specific/linux/systemd/bootchart-fix-processes-graph.patch

diff --git a/pkgs/os-specific/linux/systemd/bootchart-fix-height.patch b/pkgs/os-specific/linux/systemd/bootchart-fix-height.patch
new file mode 100644
index 000000000000..c63c8359f240
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/bootchart-fix-height.patch
@@ -0,0 +1,22 @@
+diff --git a/src/svg.c b/src/svg.c
+index f2af535..37b9758 100644
+--- a/src/svg.c
++++ b/src/svg.c
+@@ -90,7 +90,7 @@ static void svg_header(FILE *of, struct list_sample_data *head, double graph_sta
+         /* height is variable based on pss, psize, ksize */
+         h = 400.0 + (arg_scale_y * 30.0) /* base graphs and title */
+             + (arg_pss ? (100.0 * arg_scale_y) + (arg_scale_y * 7.0) : 0.0) /* pss estimate */
+-            + psize + ksize + esize + (n_cpus * 15 * arg_scale_y);
++            + psize + ksize + esize + ((n_cpus+1) * 15 * arg_scale_y);
+ 
+         fprintf(of, "<?xml version=\"1.0\" standalone=\"no\"?>\n");
+         fprintf(of, "<!DOCTYPE svg PUBLIC \"-//W3C//DTD SVG 1.1//EN\" ");
+@@ -1056,6 +1056,8 @@ static void svg_ps_bars(FILE *of,
+                                         ps->parent->pos_x,
+                                         ps->parent->pos_y);
+                         continue;
++                } else {
++                        continue;
+                 }
+ 
+                 endtime = ps->last->sampledata->sampletime;
diff --git a/pkgs/os-specific/linux/systemd/bootchart-fix-processes-graph.patch b/pkgs/os-specific/linux/systemd/bootchart-fix-processes-graph.patch
new file mode 100644
index 000000000000..c6afc709c6eb
--- /dev/null
+++ b/pkgs/os-specific/linux/systemd/bootchart-fix-processes-graph.patch
@@ -0,0 +1,95 @@
+diff --git a/src/store.c b/src/store.c
+index 42cb804..e9bd24b 100644
+--- a/src/store.c
++++ b/src/store.c
+@@ -252,48 +252,49 @@ schedstat_next:
+                         ps->sample->runtime = atoll(rt);
+                         ps->sample->waittime = atoll(wt);
+ 
+-                        /* get name, start time */
++                        /* get name, start time; requires CONFIG_SCHED_DEBUG in kernel */
+                         if (ps->sched < 0) {
+                                 sprintf(filename, "%d/sched", pid);
+                                 ps->sched = openat(procfd, filename, O_RDONLY|O_CLOEXEC);
+                                 if (ps->sched < 0)
+-                                        continue;
++                                        goto no_sched;
+                         }
+ 
+                         s = pread(ps->sched, buf, sizeof(buf) - 1, 0);
+                         if (s <= 0) {
+                                 ps->sched = safe_close(ps->sched);
+-                                continue;
++                                goto no_sched;
+                         }
+                         buf[s] = '\0';
+ 
+                         if (!sscanf(buf, "%s %*s %*s", key))
+-                                continue;
++                                goto no_sched;
+ 
+                         strscpy(ps->name, sizeof(ps->name), key);
+ 
+-                        /* cmdline */
+-                        if (arg_show_cmdline)
+-                                pid_cmdline_strscpy(procfd, ps->name, sizeof(ps->name), pid);
+-
+                         /* discard line 2 */
+                         m = bufgetline(buf);
+                         if (!m)
+-                                continue;
++                                goto no_sched;
+ 
+                         m = bufgetline(m);
+                         if (!m)
+-                                continue;
++                                goto no_sched;
+ 
+                         if (!sscanf(m, "%*s %*s %s", t))
+-                                continue;
++                                goto no_sched;
+ 
+                         r = safe_atod(t, &ps->starttime);
+                         if (r < 0)
+-                                continue;
++                                goto no_sched;
+ 
+                         ps->starttime /= 1000.0;
+ 
++no_sched:
++                        /* cmdline */
++                        if (arg_show_cmdline)
++                                pid_cmdline_strscpy(procfd, ps->name, sizeof(ps->name), pid);
++
+                         if (arg_show_cgroup)
+                                 /* if this fails, that's OK */
+                                 cg_pid_get_path(SYSTEMD_CGROUP_CONTROLLER,
+@@ -527,7 +528,7 @@ catch_rename:
+                                 sprintf(filename, "%d/sched", pid);
+                                 ps->sched = openat(procfd, filename, O_RDONLY|O_CLOEXEC);
+                                 if (ps->sched < 0)
+-                                        continue;
++                                        goto no_sched2;
+                         }
+ 
+                         s = pread(ps->sched, buf, sizeof(buf) - 1, 0);
+@@ -535,16 +536,17 @@ catch_rename:
+                                 /* clean up file descriptors */
+                                 ps->sched = safe_close(ps->sched);
+                                 ps->schedstat = safe_close(ps->schedstat);
+-                                continue;
++                                goto no_sched2;
+                         }
+ 
+                         buf[s] = '\0';
+ 
+                         if (!sscanf(buf, "%s %*s %*s", key))
+-                                continue;
++                                goto no_sched2;
+ 
+                         strscpy(ps->name, sizeof(ps->name), key);
+ 
++no_sched2:
+                         /* cmdline */
+                         if (arg_show_cmdline)
+                                 pid_cmdline_strscpy(procfd, ps->name, sizeof(ps->name), pid);
diff --git a/pkgs/os-specific/linux/systemd/bootchart.nix b/pkgs/os-specific/linux/systemd/bootchart.nix
index b63f63654d11..553be09e11eb 100644
--- a/pkgs/os-specific/linux/systemd/bootchart.nix
+++ b/pkgs/os-specific/linux/systemd/bootchart.nix
@@ -21,6 +21,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ systemd ];
 
+  patches = [
+    # https://github.com/systemd/systemd-bootchart/pull/10
+    ./bootchart-fix-processes-graph.patch
+    # https://github.com/systemd/systemd-bootchart/pull/11
+    ./bootchart-fix-height.patch
+  ];
+
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
