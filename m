From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] build-fhs-userenv: change to using bubblewrap over chrootenv
Date: Mon, 18 Feb 2019 01:31:31 +0000
Message-ID: <55973.patch.33c1f6af29d2@nixpkgs.nixlore.dev>
In-Reply-To: <55973@nixpkgs.nixlore.dev>
References: <55973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55973/commits/33c1f6af29d2625c46d7dd5af5a9b024f8e00077
X-GitHub-Login: illegalprime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-fhs-userenv/chrootenv/chrootenv.c   | 159 ------------------
 .../build-fhs-userenv/chrootenv/default.nix   |  16 --
 .../build-fhs-userenv/chrootenv/meson.build   |   5 -
 .../build-fhs-userenv/default.nix             |  68 +++++---
 pkgs/build-support/build-fhs-userenv/env.nix  |  39 +++--
 5 files changed, 70 insertions(+), 217 deletions(-)
 delete mode 100644 pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
 delete mode 100644 pkgs/build-support/build-fhs-userenv/chrootenv/default.nix
 delete mode 100644 pkgs/build-support/build-fhs-userenv/chrootenv/meson.build

diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c b/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
deleted file mode 100644
index dcb2e97aa932..000000000000
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/chrootenv.c
+++ /dev/null
@@ -1,159 +0,0 @@
-#define _GNU_SOURCE
-
-#include <glib.h>
-#include <glib/gstdio.h>
-
-#include <errno.h>
-#include <sched.h>
-#include <unistd.h>
-
-#include <sys/mount.h>
-#include <sys/stat.h>
-#include <sys/types.h>
-#include <sys/wait.h>
-#include <sys/syscall.h>
-
-#define fail(s, err) g_error("%s: %s: %s", __func__, s, g_strerror(err))
-#define fail_if(expr)                                                          \
-  if (expr)                                                                    \
-    fail(#expr, errno);
-
-const gchar *bind_blacklist[] = {"bin", "etc", "host", "real-host", "usr", "lib", "lib64", "lib32", "sbin", NULL};
-
-int pivot_root(const char *new_root, const char *put_old) {
-  return syscall(SYS_pivot_root, new_root, put_old);
-}
-
-void mount_tmpfs(const gchar *target) {
-  fail_if(mount("none", target, "tmpfs", 0, NULL));
-}
-
-void bind_mount(const gchar *source, const gchar *target) {
-  fail_if(g_mkdir(target, 0755));
-  fail_if(mount(source, target, NULL, MS_BIND | MS_REC, NULL));
-}
-
-const gchar *create_tmpdir() {
-  gchar *prefix =
-      g_build_filename(g_get_tmp_dir(), "chrootenvXXXXXX", NULL);
-  fail_if(!g_mkdtemp_full(prefix, 0755));
-  return prefix;
-}
-
-void pivot_host(const gchar *guest) {
-  g_autofree gchar *point = g_build_filename(guest, "host", NULL);
-  fail_if(g_mkdir(point, 0755));
-  fail_if(pivot_root(guest, point));
-}
-
-void bind_mount_item(const gchar *host, const gchar *guest, const gchar *name) {
-  g_autofree gchar *source = g_build_filename(host, name, NULL);
-  g_autofree gchar *target = g_build_filename(guest, name, NULL);
-
-  if (G_LIKELY(g_file_test(source, G_FILE_TEST_IS_DIR)))
-    bind_mount(source, target);
-}
-
-void bind(const gchar *host, const gchar *guest) {
-  mount_tmpfs(guest);
-  pivot_host(guest);
-
-  g_autofree gchar *host_dir = g_build_filename("/host", host, NULL);
-
-  g_autoptr(GError) err = NULL;
-  g_autoptr(GDir) dir = g_dir_open(host_dir, 0, &err);
-
-  if (err != NULL)
-    fail("g_dir_open", errno);
-
-  const gchar *item;
-
-  while ((item = g_dir_read_name(dir)))
-    if (!g_strv_contains(bind_blacklist, item))
-      bind_mount_item(host_dir, "/", item);
-}
-
-void spit(const char *path, char *fmt, ...) {
-  va_list args;
-  va_start(args, fmt);
-
-  FILE *f = g_fopen(path, "w");
-
-  if (f == NULL)
-    fail("g_fopen", errno);
-
-  g_vfprintf(f, fmt, args);
-  fclose(f);
-}
-
-int main(gint argc, gchar **argv) {
-  const gchar *self = *argv++;
-
-  if (argc < 2) {
-    g_message("%s command [arguments...]", self);
-    return 1;
-  }
-
-  g_autofree const gchar *prefix = create_tmpdir();
-
-  pid_t cpid = fork();
-
-  if (cpid < 0)
-    fail("fork", errno);
-
-  else if (cpid == 0) {
-    uid_t uid = getuid();
-    gid_t gid = getgid();
-
-    if (unshare(CLONE_NEWNS | CLONE_NEWUSER) < 0) {
-      int unshare_errno = errno;
-
-      g_message("Requires Linux version >= 3.19 built with CONFIG_USER_NS");
-      if (g_file_test("/proc/sys/kernel/unprivileged_userns_clone",
-                      G_FILE_TEST_EXISTS))
-        g_message("Run: sudo sysctl -w kernel.unprivileged_userns_clone=1");
-
-      fail("unshare", unshare_errno);
-    }
-
-    spit("/proc/self/setgroups", "deny");
-    spit("/proc/self/uid_map", "%d %d 1", uid, uid);
-    spit("/proc/self/gid_map", "%d %d 1", gid, gid);
-
-    // If there is a /host directory, assume this is nested chrootenv and use it as host instead.
-    gboolean nested_host = g_file_test("/host", G_FILE_TEST_EXISTS | G_FILE_TEST_IS_DIR);
-    g_autofree const gchar *host = nested_host ? "/host" : "/";
-
-    bind(host, prefix);
-
-    // Replace /host by an actual (inner) /host.
-    if (nested_host) {
-      fail_if(g_mkdir("/real-host", 0755));
-      fail_if(mount("/host/host", "/real-host", NULL, MS_BIND | MS_REC, NULL));
-      // For some reason umount("/host") returns EBUSY even immediately after
-      // pivot_root. We detach it at least to keep `/proc/mounts` from blowing
-      // up in nested cases.
-      fail_if(umount2("/host", MNT_DETACH));
-      fail_if(mount("/real-host", "/host", NULL, MS_MOVE, NULL));
-      fail_if(rmdir("/real-host"));
-    }
-
-    fail_if(chdir("/"));
-    fail_if(execvp(*argv, argv));
-  }
-
-  else {
-    int status;
-
-    fail_if(waitpid(cpid, &status, 0) != cpid);
-    fail_if(rmdir(prefix));
-
-    if (WIFEXITED(status))
-      return WEXITSTATUS(status);
-
-    else if (WIFSIGNALED(status))
-      kill(getpid(), WTERMSIG(status));
-
-    return 1;
-  }
-}
diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix b/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix
deleted file mode 100644
index 70a7a43bd398..000000000000
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/default.nix
+++ /dev/null
@@ -1,16 +0,0 @@
-{ stdenv, meson, ninja, pkgconfig, glib }:
-
-stdenv.mkDerivation {
-  name = "chrootenv";
-  src = ./.;
-
-  nativeBuildInputs = [ meson ninja pkgconfig ];
-  buildInputs = [ glib ];
-
-  meta = with stdenv.lib; {
-    description = "Setup mount/user namespace for FHS emulation";
-    license = licenses.mit;
-    maintainers = with maintainers; [ yegortimoshenko ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/build-support/build-fhs-userenv/chrootenv/meson.build b/pkgs/build-support/build-fhs-userenv/chrootenv/meson.build
deleted file mode 100644
index 6d0770a0dc4a..000000000000
--- a/pkgs/build-support/build-fhs-userenv/chrootenv/meson.build
+++ /dev/null
@@ -1,5 +0,0 @@
-project('chrootenv', 'c')
-
-glib = dependency('glib-2.0')
-
-executable('chrootenv', 'chrootenv.c', dependencies: [glib], install: true)
diff --git a/pkgs/build-support/build-fhs-userenv/default.nix b/pkgs/build-support/build-fhs-userenv/default.nix
index 707b256cd4b4..250a0cbbfa08 100644
--- a/pkgs/build-support/build-fhs-userenv/default.nix
+++ b/pkgs/build-support/build-fhs-userenv/default.nix
@@ -1,35 +1,69 @@
-{ callPackage, runCommand, writeScript, stdenv, coreutils }:
+{ callPackage, runCommand, writeShellScriptBin, stdenv, coreutils, bubblewrap }:
 
 let buildFHSEnv = callPackage ./env.nix { }; in
 
-args@{ name, runScript ? "bash", extraInstallCommands ? "", meta ? {}, passthru ? {}, ... }:
+args @ {
+  name,
+  runScript ? "bash",
+  extraInstallCommands ? "",
+  meta ? {},
+  passthru ? {},
+  ...
+}:
 
+with builtins;
 let
-  env = buildFHSEnv (removeAttrs args [ "runScript" "extraInstallCommands" "meta" "passthru" ]);
+  env = buildFHSEnv (removeAttrs args [
+    "runScript" "extraInstallCommands" "meta" "passthru"
+  ]);
 
   chrootenv = callPackage ./chrootenv {};
 
-  init = run: writeScript "${name}-init" ''
-    #! ${stdenv.shell}
-    for i in ${env}/* /host/*; do
+  init = run: writeShellScriptBin "${name}-init" ''
+    source /etc/profile
+    exec ${run} "$@"
+  '';
+
+  bwrap_cmd = { init_args ? "" }: ''
+    blacklist="/nix /dev /proc"
+    ro_mounts=""
+    for i in ${env}/*; do
       path="/''${i##*/}"
-      [ -e "$path" ] || ${coreutils}/bin/ln -s "$i" "$path"
+      ro_mounts="$ro_mounts --ro-bind $i $path"
+      blacklist="$blacklist $path"
     done
 
-    [ -d "$1" ] && [ -r "$1" ] && cd "$1"
-    shift
+    auto_mounts=""
+    # loop through all directories in the root
+    for dir in /*; do
+      # if it is a directory and it is not in the blacklist
+      if [[ -d "$dir" ]] && grep -v "$dir" <<< "$blacklist" >/dev/null; then
+        # add it to the mount list
+        auto_mounts="$auto_mounts --bind $dir $dir"
+      fi
+    done
 
-    source /etc/profile
-    exec ${run} "$@"
+    exec ${bubblewrap}/bin/bwrap \
+      --dev /dev \
+      --proc /proc \
+      --chdir "$(pwd)" \
+      --unshare-all \
+      --share-net \
+      --die-with-parent \
+      --ro-bind /nix /nix \
+      --ro-bind /etc /host-etc \
+      $ro_mounts \
+      $auto_mounts \
+      ${init runScript}/bin/${name}-init ${init_args}
   '';
 
+  bin = writeShellScriptBin name (bwrap_cmd { init_args = ''"$@"''; });
+
 in runCommand name {
   inherit meta;
   passthru = passthru // {
     env = runCommand "${name}-shell-env" {
-      shellHook = ''
-        exec ${chrootenv}/bin/chrootenv ${init runScript} "$(pwd)"
-      '';
+      shellHook = bwrap_cmd {};
     } ''
       echo >&2 ""
       echo >&2 "*** User chroot 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
@@ -39,10 +73,6 @@ in runCommand name {
   };
 } ''
   mkdir -p $out/bin
-  cat <<EOF >$out/bin/${name}
-  #! ${stdenv.shell}
-  exec ${chrootenv}/bin/chrootenv ${init runScript} "\$(pwd)" "\$@"
-  EOF
-  chmod +x $out/bin/${name}
+  ln -s ${bin}/bin/${name} $out/bin/${name}
   ${extraInstallCommands}
 ''
diff --git a/pkgs/build-support/build-fhs-userenv/env.nix b/pkgs/build-support/build-fhs-userenv/env.nix
index 295b17eec67c..ea02e8b9677b 100644
--- a/pkgs/build-support/build-fhs-userenv/env.nix
+++ b/pkgs/build-support/build-fhs-userenv/env.nix
@@ -79,39 +79,42 @@ let
       ln -s ${etcProfile} profile
 
       # compatibility with NixOS
-      ln -s /host/etc/static static
+      ln -s /host-etc/static static
 
       # symlink some NSS stuff
-      ln -s /host/etc/passwd passwd
-      ln -s /host/etc/group group
-      ln -s /host/etc/shadow shadow
-      ln -s /host/etc/hosts hosts
-      ln -s /host/etc/resolv.conf resolv.conf
-      ln -s /host/etc/nsswitch.conf nsswitch.conf
+      ln -s /host-etc/passwd passwd
+      ln -s /host-etc/group group
+      ln -s /host-etc/shadow shadow
+      ln -s /host-etc/hosts hosts
+      ln -s /host-etc/resolv.conf resolv.conf
+      ln -s /host-etc/nsswitch.conf nsswitch.conf
 
       # symlink sudo and su stuff
-      ln -s /host/etc/login.defs login.defs
-      ln -s /host/etc/sudoers sudoers
-      ln -s /host/etc/sudoers.d sudoers.d
+      ln -s /host-etc/login.defs login.defs
+      ln -s /host-etc/sudoers sudoers
+      ln -s /host-etc/sudoers.d sudoers.d
 
       # symlink other core stuff
-      ln -s /host/etc/localtime localtime
-      ln -s /host/etc/zoneinfo zoneinfo
-      ln -s /host/etc/machine-id machine-id
-      ln -s /host/etc/os-release os-release
+      ln -s /host-etc/localtime localtime
+      ln -s /host-etc/zoneinfo zoneinfo
+      ln -s /host-etc/machine-id machine-id
+      ln -s /host-etc/os-release os-release
 
       # symlink PAM stuff
-      ln -s /host/etc/pam.d pam.d
+      ln -s /host-etc/pam.d pam.d
 
       # symlink fonts stuff
-      ln -s /host/etc/fonts fonts
+      ln -s /host-etc/fonts fonts
 
       # symlink ALSA stuff
-      ln -s /host/etc/asound.conf asound.conf
+      ln -s /host-etc/asound.conf asound.conf
 
       # symlink SSL certs
       mkdir -p ssl
-      ln -s /host/etc/ssl/certs ssl/certs
+      ln -s /host-etc/ssl/certs ssl/certs
+
+      # Fedora stores certs in another directory
+      ln -s /host-etc/pki pki
 
       # symlink /etc/mtab -> /proc/mounts (compat for old userspace progs)
       ln -s /proc/mounts mtab
