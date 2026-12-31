From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] systemd: 262.2 -> 263
Date: Thu, 31 Dec 2026 11:24:27 +0000
Message-ID: <609787.patch.ea096b433cab@nixpkgs.nixlore.dev>
In-Reply-To: <609787@nixpkgs.nixlore.dev>
References: <609787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609787/commits/ea096b433cab1ddf1603ed4fd294414d939d1422
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231112427.ZBelliVRkEgwCHF4kTrZPCyKrEM58jhKnOF9hPXTyXw@z>

Drops 0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
because systemd added a new meson flag that can be used to set an extra
search path. Now we can just use that so that systemd can find it's own
binaries in it's $out.
---
 ...on-t-try-to-unmount-nix-or-nix-store.patch |   4 +-
 ...e-usr-share-zoneinfo-to-etc-zoneinfo.patch |  44 +++----
 ...3-add-rootprefix-to-lookup-dir-paths.patch |   2 +-
 ...-placeholder-for-DEFAULT_PATH_NORMAL.patch |  31 -----
 pkgs/os-specific/linux/systemd/default.nix    | 119 ++++++++++++------
 pkgs/top-level/all-packages.nix               |  15 ++-
 6 files changed, 121 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch

diff --git a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
index facc8274ee4b..313a19eff25b 100644
--- a/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
+++ b/pkgs/os-specific/linux/systemd/0001-Don-t-try-to-unmount-nix-or-nix-store.patch
@@ -14,7 +14,7 @@ Original-Author: Eelco Dolstra <eelco.dolstra@logicblox.com>
  2 files changed, 6 insertions(+), 2 deletions(-)
 
 diff --git a/src/shared/fstab-util.c b/src/shared/fstab-util.c
-index a4f5e34..d506b55 100644
+index 44c0a892ba..92237cff5d 100644
 --- a/src/shared/fstab-util.c
 +++ b/src/shared/fstab-util.c
 @@ -76,6 +76,8 @@ bool fstab_is_extrinsic(const char *mount, const char *opts) {
@@ -27,7 +27,7 @@ index a4f5e34..d506b55 100644
                          "/etc"))
                  return true;
 diff --git a/src/shutdown/umount.c b/src/shutdown/umount.c
-index bab495d..a425198 100644
+index 950cbcf357..5ee6c717ce 100644
 --- a/src/shutdown/umount.c
 +++ b/src/shutdown/umount.c
 @@ -178,8 +178,10 @@ int mount_points_list_get(FILE *f, MountPoint **head) {
diff --git a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
index d7ae8f355463..a48c22a994c5 100644
--- a/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
+++ b/pkgs/os-specific/linux/systemd/0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
@@ -13,7 +13,7 @@ NixOS uses this path.
  5 files changed, 20 insertions(+), 20 deletions(-)
 
 diff --git a/man/localtime.xml b/man/localtime.xml
-index 3a13e04..4fd5806 100644
+index 3a13e04a27..4fd58068a1 100644
 --- a/man/localtime.xml
 +++ b/man/localtime.xml
 @@ -20,7 +20,7 @@
@@ -35,10 +35,10 @@ index 3a13e04..4fd5806 100644
      <literal>Etc/UTC</literal>. The resulting link should lead to the
      corresponding binary
 diff --git a/src/basic/time-util.c b/src/basic/time-util.c
-index 44c5306..9772d8f 100644
+index 1017498aba..cf156d437e 100644
 --- a/src/basic/time-util.c
 +++ b/src/basic/time-util.c
-@@ -1459,7 +1459,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
+@@ -1454,7 +1454,7 @@ static int get_timezones_from_zone1970_tab(char ***ret) {
  
          assert(ret);
  
@@ -47,7 +47,7 @@ index 44c5306..9772d8f 100644
          if (!f)
                  return -errno;
  
-@@ -1504,7 +1504,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
+@@ -1499,7 +1499,7 @@ static int get_timezones_from_tzdata_zi(char ***ret) {
  
          assert(ret);
  
@@ -56,16 +56,16 @@ index 44c5306..9772d8f 100644
          if (!f)
                  return -errno;
  
-@@ -1619,7 +1619,7 @@ int verify_timezone(const char *name, int log_level) {
+@@ -1614,7 +1614,7 @@ int verify_timezone(const char *name, int log_level) {
          if (p - name >= PATH_MAX)
                  return -ENAMETOOLONG;
  
 -        t = strjoina("/usr/share/zoneinfo/", name);
 +        t = strjoina("/etc/zoneinfo/", name);
  
-         fd = open(t, O_RDONLY|O_CLOEXEC);
+         fd = xopenat(AT_FDCWD, t, O_RDONLY);
          if (fd < 0)
-@@ -1691,7 +1691,7 @@ int get_timezone(char **ret) {
+@@ -1686,7 +1686,7 @@ int get_timezone(char **ret) {
          if (r < 0)
                  return r; /* Return EINVAL if not a symlink */
  
@@ -75,38 +75,38 @@ index 44c5306..9772d8f 100644
                  return -EINVAL;
          if (!timezone_is_valid(e, LOG_DEBUG))
 diff --git a/src/firstboot/firstboot.c b/src/firstboot/firstboot.c
-index 3941618..4469dfb 100644
+index f575f51e8a..7c32a7717a 100644
 --- a/src/firstboot/firstboot.c
 +++ b/src/firstboot/firstboot.c
-@@ -631,7 +631,7 @@ static int prompt_timezone(int rfd, sd_varlink **mute_console_link) {
+@@ -725,7 +725,7 @@ static int prompt_timezone(Context *c, int rfd, sd_varlink **mute_console_link)
  
- static int process_timezone(int rfd, sd_varlink **mute_console_link) {
+ static int process_timezone(Context *c, int rfd, sd_varlink **mute_console_link) {
          _cleanup_close_ int pfd = -EBADF;
 -        _cleanup_free_ char *f = NULL, *relpath = NULL;
 +        _cleanup_free_ char *f = NULL;
          const char *e;
          int r;
  
-@@ -677,12 +677,9 @@ static int process_timezone(int rfd, sd_varlink **mute_console_link) {
-         if (isempty(arg_timezone))
+@@ -772,12 +772,9 @@ static int process_timezone(Context *c, int rfd, sd_varlink **mute_console_link)
+         if (isempty(c->timezone))
                  return 0;
  
--        e = strjoina("/usr/share/zoneinfo/", arg_timezone);
+-        e = strjoina("/usr/share/zoneinfo/", c->timezone);
 -        r = path_make_relative_parent(etc_localtime(), e, &relpath);
 -        if (r < 0)
 -                return r;
-+        e = strjoina("zoneinfo/", arg_timezone);
++        e = strjoina("zoneinfo/", c->timezone);
  
--        r = symlinkat_atomic_full_label(relpath, pfd, f, SYMLINK_LABEL, arg_label_context);
-+        r = symlinkat_atomic_full_label(e, pfd, f, SYMLINK_LABEL, arg_label_context);
+-        r = symlinkat_atomic_full_label(relpath, pfd, f, SYMLINK_LABEL, c->label_context);
++        r = symlinkat_atomic_full_label(e, pfd, f, SYMLINK_LABEL, c->label_context);
          if (r < 0)
                  return log_error_errno(r, "Failed to create /etc/localtime symlink: %m");
  
 diff --git a/src/nspawn/nspawn.c b/src/nspawn/nspawn.c
-index 1c68738..4b2efeb 100644
+index 41760045c4..0fb5f53ad5 100644
 --- a/src/nspawn/nspawn.c
 +++ b/src/nspawn/nspawn.c
-@@ -1711,8 +1711,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
+@@ -1709,8 +1709,8 @@ int userns_mkdir(const char *root, const char *path, mode_t mode, uid_t uid, gid
  static const char *timezone_from_path(const char *path) {
          return PATH_STARTSWITH_SET(
                          path,
@@ -118,10 +118,10 @@ index 1c68738..4b2efeb 100644
  
  static bool etc_writable(void) {
 diff --git a/src/timedate/timedated.c b/src/timedate/timedated.c
-index e9c0c56..35c606b 100644
+index bb7173b465..775b20a2a2 100644
 --- a/src/timedate/timedated.c
 +++ b/src/timedate/timedated.c
-@@ -270,7 +270,7 @@ static int context_read_data(Context *c) {
+@@ -286,7 +286,7 @@ static int context_read_data(Context *c) {
  
          r = get_timezone(&t);
          if (r == -EINVAL)
@@ -130,7 +130,7 @@ index e9c0c56..35c606b 100644
          else if (r < 0)
                  log_warning_errno(r, "Failed to get target of /etc/localtime: %m");
  
-@@ -294,7 +294,7 @@ static int context_write_data_timezone(Context *c) {
+@@ -310,7 +310,7 @@ static int context_write_data_timezone(Context *c) {
  
          if (isempty(c->zone) || streq(c->zone, "UTC")) {
  
@@ -139,7 +139,7 @@ index e9c0c56..35c606b 100644
  
                          if (unlink(etc_localtime()) < 0 && errno != ENOENT)
                                  return -errno;
-@@ -302,17 +302,20 @@ static int context_write_data_timezone(Context *c) {
+@@ -318,17 +318,20 @@ static int context_write_data_timezone(Context *c) {
                          return 0;
                  }
  
diff --git a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
index 5052db614f19..479d58b329c7 100644
--- a/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
+++ b/pkgs/os-specific/linux/systemd/0003-add-rootprefix-to-lookup-dir-paths.patch
@@ -12,7 +12,7 @@ files that I might have missed.
  1 file changed, 4 insertions(+), 2 deletions(-)
 
 diff --git a/src/basic/constants.h b/src/basic/constants.h
-index 475d8bf..fa11813 100644
+index bb6751d97a..288f655441 100644
 --- a/src/basic/constants.h
 +++ b/src/basic/constants.h
 @@ -40,13 +40,15 @@
diff --git a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
deleted file mode 100644
index d05e6d26ea3e..000000000000
--- a/pkgs/os-specific/linux/systemd/0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Florian Klink <flokli@flokli.de>
-Date: Sun, 8 Mar 2020 01:05:54 +0100
-Subject: [PATCH] path-util.h: add placeholder for DEFAULT_PATH_NORMAL
-
-This will be the $PATH used to lookup ExecStart= etc. options, which
-systemd itself uses extensively.
----
- src/basic/path-util.h | 8 ++++----
- 1 file changed, 4 insertions(+), 4 deletions(-)
-
-diff --git a/src/basic/path-util.h b/src/basic/path-util.h
-index 7865906..c41b42a 100644
---- a/src/basic/path-util.h
-+++ b/src/basic/path-util.h
-@@ -9,11 +9,11 @@
- #define PATH_MERGED_BIN(x) x "bin"
- #define PATH_MERGED_BIN_NULSTR(x) x "bin\0"
- 
--#define DEFAULT_PATH_WITH_FULL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_SPLIT_BIN("/usr/")
--#define DEFAULT_PATH_WITH_LOCAL_SBIN PATH_SPLIT_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
--#define DEFAULT_PATH_WITHOUT_SBIN PATH_MERGED_BIN("/usr/local/") ":" PATH_MERGED_BIN("/usr/")
-+#define DEFAULT_PATH_WITH_FULL_SBIN "@defaultPathNormal@"
-+#define DEFAULT_PATH_WITH_LOCAL_SBIN DEFAULT_PATH_WITH_FULL_SBIN
-+#define DEFAULT_PATH_WITHOUT_SBIN DEFAULT_PATH_WITH_FULL_SBIN
- 
--#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN ":" PATH_SPLIT_BIN("/")
-+#define DEFAULT_PATH_COMPAT DEFAULT_PATH_WITH_FULL_SBIN
- 
- const char* default_PATH(void);
- 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7a819adc9a1b..4797b59bc72b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -23,7 +23,6 @@
 
   # Mandatory dependencies
   util-linux,
-  kbd,
   kmod,
   libxcrypt,
 
@@ -53,8 +52,6 @@
   libselinux,
   withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
   libseccomp,
-  withKexectools ? lib.meta.availableOn stdenv.hostPlatform kexec-tools,
-  kexec-tools,
   bash,
   bashNonInteractive,
   libmicrohttpd,
@@ -64,6 +61,8 @@
   qrencode,
   libarchive,
   llvmPackages,
+  rustc,
+  rust-bindgen,
 
   # the (optional) BPF feature requires bpftool, libbpf, clang and llvm-strip to
   # be available during build time.
@@ -90,6 +89,7 @@
   withAnalyze ? true,
   withApparmor ? true,
   withAudit ? true,
+  withBatteryCheck ? true,
   # compiles systemd-boot, assumes EFI is available.
   withBootloader ?
     withEfi
@@ -99,16 +99,20 @@
   withCompression ? true,
   withCoredump ? true,
   withCryptsetup ? true,
+  withClonesetup ? true,
   withRepart ? true,
   withDocumentation ? true,
   withEfi ? stdenv.hostPlatform.isEfi,
   withFido2 ? true,
   withFirstboot ? true,
+  withGrowfs ? true,
   withHomed ? true,
   withHostnamed ? true,
   withHwdb ? true,
+  withHibernate ? true,
   withImportd ? true,
   withImds ? true,
+  withIntegritysetup ? true,
   withKmod ? true,
   withLibBPF ?
     lib.versionAtLeast buildPackages.llvmPackages.clang.version "10.0"
@@ -132,6 +136,8 @@
   withLogind ? true,
   withMachined ? true,
   withMan ? !buildLibsOnly,
+  withMeasure ? true,
+  withMime ? true,
   withNetworkd ? true,
   withNspawn ? !buildLibsOnly,
   withNss ? !stdenv.hostPlatform.isMusl,
@@ -144,8 +150,13 @@
   withPortabled ? true,
   withQrencode ? true,
   withRemote ? true,
+  withReport ? true,
   withResolved ? true,
+  # Enable Rust components (currently systemd-keyring-setup). Upstream does not
+  # support Rust when cross-compiling yet.
+  withRust ? lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform,
   withShellCompletions ? true,
+  withSleep ? true,
   withStorage ? true,
   withSysinstall ? true,
   withSysusers ? true,
@@ -162,10 +173,13 @@
   # attempt to load a service which does not exist, resulting in errors.
   withUtmp ? !stdenv.hostPlatform.isMusl,
   withVmspawn ? true,
+  withVeritysetup ? true,
+  withValidatefs ? true,
   # The BPF programs backing nsresourced/mountfsd need a vmlinux.h, which is
   # only available when a kernel BTF is provided (see vmlinux-btf above).
   withNsresourced ? withLibBPF && vmlinux-btf != null,
   withMountfsd ? withLibBPF && vmlinux-btf != null,
+  withVarlinkMonitord ? withLibBPF && vmlinux-btf != null,
   # kernel-install shouldn't usually be used on NixOS, but can be useful, e.g. for
   # building disk images for non-NixOS systems. To save users from trying to use it
   # on their live NixOS system, we disable it by default.
@@ -188,19 +202,23 @@
 }:
 
 assert withImportd -> withCompression;
+assert withIntegritysetup -> withCryptsetup;
 assert withCoredump -> withCompression;
 assert withHomed -> withCryptsetup;
 assert withHomed -> withPam;
 assert withHomed -> withOpenSSL;
+assert withHibernate -> withSleep;
 assert withFido2 -> withOpenSSL;
 assert withSysupdate -> withImportd;
 assert withNsresourced -> withLibBPF;
 assert withMountfsd -> withLibBPF;
+assert withMeasure -> (withOpenSSL && withTpm2Tss);
 assert withImportd -> withOpenSSL;
 assert withUkify -> (withEfi && withBootloader);
 assert withRepart -> withCryptsetup;
 assert withBootloader -> withEfi;
-assert withStorage; # installed by default in 262, meson option in 263
+assert withVeritysetup -> withCryptsetup;
+assert withVarlinkMonitord -> withLibBPF;
 
 let
   wantCurl = withRemote || withImportd || withImds;
@@ -210,17 +228,17 @@ let
   # command:
   #  $ curl -s https://api.github.com/repos/systemd/systemd/releases/latest | \
   #     jq '.created_at|strptime("%Y-%m-%dT%H:%M:%SZ")|mktime'
-  releaseTimestamp = "1793885120";
+  releaseTimestamp = "1797518573";
 in
 stdenv.mkDerivation (finalAttrs: {
   inherit pname;
-  version = "262.2";
+  version = "263";
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "systemd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BNL7ah1mtw4G94Sbuj9RL7/XDliI3lZFi0XBeQcMtqg=";
+    hash = "sha256-qBJdW4UvAXhQA2oVX7/aNmh80pNTE2a465nwoxpHjps=";
   };
 
   # PATCH POLICY
@@ -248,32 +266,29 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-Don-t-try-to-unmount-nix-or-nix-store.patch
     ./0002-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
     ./0003-add-rootprefix-to-lookup-dir-paths.patch
-    ./0004-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
   ];
 
-  postPatch = ''
-    substituteInPlace src/basic/path-util.h --replace-fail "@defaultPathNormal@" "${placeholder "out"}/bin/"
-  ''
-  + lib.optionalString withLibBPF ''
-    substituteInPlace src/bpf/meson.build \
-      --replace-fail "find_program('clang'" "find_program('${stdenv.cc.targetPrefix}clang'"
-  ''
-  + lib.optionalString withUkify ''
-    substituteInPlace src/ukify/ukify.py \
-      --replace-fail \
-      "'readelf'" \
-      "'${targetPackages.stdenv.cc.bintools.targetPrefix}readelf'" \
-      --replace-fail \
-      "/usr/lib/systemd/boot/efi" \
-      "$out/lib/systemd/boot/efi"
-  ''
-  # Finally, patch shebangs in scripts used at build time. This must not patch
-  # scripts that will end up in the output, to avoid build platform references
-  # when cross-compiling.
-  + ''
-    shopt -s extglob
-    patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
-  '';
+  postPatch =
+    lib.optionalString withLibBPF ''
+      substituteInPlace src/bpf/meson.build \
+        --replace-fail "find_program('clang'" "find_program('${stdenv.cc.targetPrefix}clang'"
+    ''
+    + lib.optionalString withUkify ''
+      substituteInPlace src/ukify/ukify.py \
+        --replace-fail \
+        "'readelf'" \
+        "'${targetPackages.stdenv.cc.bintools.targetPrefix}readelf'" \
+        --replace-fail \
+        "/usr/lib/systemd/boot/efi" \
+        "$out/lib/systemd/boot/efi"
+    ''
+    # Finally, patch shebangs in scripts used at build time. This must not patch
+    # scripts that will end up in the output, to avoid build platform references
+    # when cross-compiling.
+    + ''
+      shopt -s extglob
+      patchShebangs tools test src/!(rpm|kernel-install|ukify) src/kernel-install/test-kernel-install.sh
+    '';
 
   outputs = [
     "out"
@@ -327,6 +342,10 @@ stdenv.mkDerivation (finalAttrs: {
     bpftools
     buildPackages.llvmPackages.clang
     buildPackages.llvmPackages.libllvm
+  ]
+  ++ lib.optionals withRust [
+    rustc
+    rust-bindgen
   ];
 
   autoPatchelfFlags = [
@@ -361,7 +380,6 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional withCoredump elfutils
   ++ lib.optional withCryptsetup cryptsetup
-  ++ lib.optional withKexectools kexec-tools
   ++ lib.optional withKmod kmod
   ++ lib.optional withLibidn2 libidn2
   ++ lib.optional withLibseccomp libseccomp
@@ -402,16 +420,18 @@ stdenv.mkDerivation (finalAttrs: {
 
     (lib.mesonOption "mode" "release")
 
+    # Experimental features require opt-in via $SYSTEMD_EXPERIMENTAL=1.
+    # Explicitly set this so that we're independent of upstream changes to the
+    # default.
+    (lib.mesonOption "experimental" "envvar")
+
     # Linking of systemd programs
     (lib.mesonOption "libc" (if stdenv.hostPlatform.isMusl then "musl" else "glibc"))
+    (lib.mesonBool "pack-relative-relocs" true)
 
     # Paths to programs
-    (lib.mesonOption "kexec-path" (lib.optionalString withKexectools "${kexec-tools}/bin/kexec"))
-    (lib.mesonOption "kmod-path" (lib.optionalString withKmod "${kmod}/bin/kmod"))
-    (lib.mesonOption "loadkeys-path" (lib.optionalString withVConsole "${kbd}/bin/loadkeys"))
     (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
     (lib.mesonOption "nologin-path" "${lib.getOutput "login" util-linux}/bin/nologin")
-    (lib.mesonOption "setfont-path" (lib.optionalString withVConsole "${kbd}/bin/setfont"))
     (lib.mesonOption "sulogin-path" "${lib.getOutput "login" util-linux}/bin/sulogin")
     (lib.mesonOption "swapoff-path" "${lib.getOutput "swap" util-linux}/sbin/swapoff")
     (lib.mesonOption "swapon-path" "${lib.getOutput "swap" util-linux}/sbin/swapon")
@@ -424,6 +444,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Use the correct path for Bash for user shells (e.g. used in nspawn and
     # homed), which otherwise defaults to /bin/bash.
     (lib.mesonOption "default-user-shell" "/run/current-system/sw/bin/bash")
+    # Let systemd find it's own binaries by default (most importantly in
+    # units).
+    (lib.mesonOption "extra-exec-search-path" "${placeholder "out"}/bin/")
     (lib.mesonBool "gshadow" (!stdenv.hostPlatform.isMusl))
     (lib.mesonBool "log-trace" withLogTrace)
     # Attempts to check /usr/sbin and that fails in macOS sandbox because
@@ -442,21 +465,28 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Enablement and installation of components
     (lib.mesonBool "analyze" withAnalyze)
+    (lib.mesonEnable "battery-check" withBatteryCheck)
+    (lib.mesonEnable "clonesetup" withClonesetup)
     (lib.mesonBool "coredump" withCoredump)
     (lib.mesonBool "create-log-dirs" false)
     (lib.mesonBool "efi" withEfi)
     (lib.mesonBool "firstboot" withFirstboot)
+    (lib.mesonEnable "growfs" withGrowfs)
+    (lib.mesonBool "hibernate" withHibernate)
     (lib.mesonEnable "homed" withHomed)
     (lib.mesonBool "hostnamed" withHostnamed)
     (lib.mesonBool "hwdb" withHwdb)
     (lib.mesonEnable "imds" withImds)
     (lib.mesonEnable "importd" withImportd)
     (lib.mesonBool "install-sysconfdir" false)
+    (lib.mesonEnable "integritysetup" withIntegritysetup)
     (lib.mesonBool "kernel-install" withKernelInstall)
     (lib.mesonBool "ldconfig" false)
     (lib.mesonBool "localed" withLocaled)
     (lib.mesonBool "logind" withLogind)
     (lib.mesonBool "machined" withMachined)
+    (lib.mesonEnable "measure" withMeasure)
+    (lib.mesonEnable "mime" withMime)
     (lib.mesonBool "mountfsd" withMountfsd)
     (lib.mesonBool "networkd" withNetworkd)
     (lib.mesonEnable "nspawn" withNspawn)
@@ -470,7 +500,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "quotacheck" false)
     (lib.mesonEnable "remote" withRemote)
     (lib.mesonEnable "repart" withRepart)
+    (lib.mesonEnable "report" withReport)
     (lib.mesonBool "resolve" withResolved)
+    (lib.mesonEnable "sleep" withSleep)
+    (lib.mesonEnable "storage" withStorage)
     (lib.mesonBool "sysinstall" withSysinstall)
     (lib.mesonEnable "sysupdate" withSysupdate)
     (lib.mesonEnable "sysupdated" withSysupdate)
@@ -480,7 +513,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonBool "userdb" withUserDb)
     (lib.mesonEnable "ukify" withUkify)
     (lib.mesonBool "utmp" withUtmp)
+    (lib.mesonEnable "validatefs" withValidatefs)
+    (lib.mesonBool "varlink-monitord" withVarlinkMonitord)
     (lib.mesonBool "vconsole" withVConsole)
+    (lib.mesonEnable "veritysetup" withVeritysetup)
     (lib.mesonEnable "vmspawn" withVmspawn)
 
     # Documentation and translations
@@ -538,6 +574,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "pcre2" withPCRE2)
     (lib.mesonEnable "pwquality" withPasswordQuality)
     (lib.mesonEnable "qrencode" withQrencode)
+    (lib.mesonEnable "rust" withRust)
     (lib.mesonEnable "tpm2" withTpm2Tss)
     (lib.mesonOption "vmlinux-h" (if vmlinux-btf != null then "provided" else "disabled"))
     (lib.mesonOption "vmlinux-h-path" (
@@ -560,6 +597,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "sbat-distro-pkgname" pname)
     (lib.mesonOption "sbat-distro-version" finalAttrs.version)
     (lib.mesonOption "sbat-distro-url" "https://nixos.org/")
+    (lib.mesonEnable "efi-secondary-arch" false)
 
     (lib.mesonOption "bashcompletiondir" (lib.optionalString (!withShellCompletions) "no"))
     (lib.mesonOption "zshcompletiondir" (lib.optionalString (!withShellCompletions) "no"))
@@ -697,25 +735,32 @@ stdenv.mkDerivation (finalAttrs: {
       withFido2
       withHostnamed
       withImportd
+      withIntegritysetup
       withKmod
       withLocaled
       withLogind
       withMachined
+      withMeasure
       withNetworkd
       withNsresourced
       withMountfsd
       withNspawn
       withRepart
+      withReport
+      withRust
       withPortabled
+      withSleep
       withStorage
       withSysupdate
       withTimedated
       withTpm2Tss
       withUtmp
+      withValidatefs
+      withVarlinkMonitord
+      withVeritysetup
       withVmspawn
       util-linux
       kmod
-      kbd
       ;
 
     # Many TPM2-related units are only installed if this trio of features are
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f9225103f5c..2c133ca67eb0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7151,24 +7151,32 @@ with pkgs;
     withAnalyze = false;
     withApparmor = false;
     withAudit = false;
+    withBatteryCheck = false;
     withCompression = false;
     withCoredump = false;
     withCryptsetup = false;
+    withClonesetup = false;
     withRepart = false;
+    withReport = false;
     withDocumentation = false;
     withEfi = false;
     withFido2 = false;
+    withGrowfs = false;
     withHostnamed = false;
     withHomed = false;
     withHwdb = false;
+    withHibernate = false;
     withImportd = false;
     withImds = false;
+    withIntegritysetup = false;
     withLibBPF = false;
     vmlinux-btf = null;
     withLibidn2 = false;
     withLocaled = false;
     withLogind = false;
     withMachined = false;
+    withMeasure = false;
+    withMime = false;
     withNetworkd = false;
     withNss = false;
     withOomd = false;
@@ -7179,10 +7187,13 @@ with pkgs;
     withPortabled = false;
     withRemote = false;
     withResolved = false;
+    withRust = false;
     withShellCompletions = false;
     withSysinstall = false;
     withSysupdate = false;
     withSysusers = false;
+    withSleep = false;
+    withStorage = false;
     withTimedated = false;
     withTimesyncd = false;
     withTpm2Tss = false;
@@ -7194,9 +7205,11 @@ with pkgs;
     withQrencode = false;
     withLibarchive = false;
     withVConsole = false;
+    withVeritysetup = false;
+    withValidatefs = false;
+    withVarlinkMonitord = false;
     # withKmod = false; # breaks udevCheckHook of bcache-tools
     withFirstboot = false;
-    withKexectools = false;
     withLibseccomp = false;
     withNspawn = false;
   };
