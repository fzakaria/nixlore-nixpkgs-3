From: "j-keck" <jhyphenkeck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libcap_progs: fix bash path
Date: Mon, 02 Feb 2015 21:10:02 +0000
Message-ID: <6109.patch.eb54864494ff@nixpkgs.nixlore.dev>
In-Reply-To: <6109@nixpkgs.nixlore.dev>
References: <6109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6109/commits/eb54864494ffa54418b1f0f0e981b3d202f03c20
X-GitHub-Login: j-keck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  * in progs/capsh.c is the bash path hardcoded to '/bin/bash'
  * this fix set's the path to '/var/run/current-system/sw/bin/bash'
---
 .../linux/libcap/progs-bash-path.patch            | 15 +++++++++++++++
 pkgs/os-specific/linux/libcap/progs.nix           |  2 ++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/os-specific/linux/libcap/progs-bash-path.patch

diff --git a/pkgs/os-specific/linux/libcap/progs-bash-path.patch b/pkgs/os-specific/linux/libcap/progs-bash-path.patch
new file mode 100644
index 000000000000..359d95400fa6
--- /dev/null
+++ b/pkgs/os-specific/linux/libcap/progs-bash-path.patch
@@ -0,0 +1,15 @@
+this patch set the bash path from '/bin/bash' to '/var/run/current-system/sw/bin/bash'
+
+diff --git a/progs/capsh.c b/progs/capsh.c
+index 52336d7..fd98a03 100644
+--- a/progs/capsh.c
++++ b/progs/capsh.c
+@@ -556,7 +556,7 @@ int main(int argc, char *argv[], char *envp[])
+ 	    }
+ 	    printf("\n");
+ 	} else if ((!strcmp("--", argv[i])) || (!strcmp("==", argv[i]))) {
+-	    argv[i] = strdup(argv[i][0] == '-' ? "/bin/bash" : argv[0]);
++	    argv[i] = strdup(argv[i][0] == '-' ? "/var/run/current-system/sw/bin/bash" : argv[0]);
+ 	    argv[argc] = NULL;
+ 	    execve(argv[i], argv+i, envp);
+ 	    fprintf(stderr, "execve /bin/bash failed!\n");
diff --git a/pkgs/os-specific/linux/libcap/progs.nix b/pkgs/os-specific/linux/libcap/progs.nix
index 1902b4acb1a4..c287c4379586 100644
--- a/pkgs/os-specific/linux/libcap/progs.nix
+++ b/pkgs/os-specific/linux/libcap/progs.nix
@@ -9,6 +9,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libcap ];
 
+  patches = [ ./progs-bash-path.patch ];
+
   preConfigure = "cd progs";
 
   installFlags = "RAISE_SETFCAP=no";
