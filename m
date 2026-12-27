From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] systemd: sort the meson options
Date: Sun, 27 Dec 2026 00:45:23 +0000
Message-ID: <607833.patch.e7e3cec24a49@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/e7e3cec24a497723243dc383846f51ba2f750026
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The meson option are now categorized and sorted to match systemd 263's
meson_options.txt. This also shifts the conditionals to live inside the
options; some settings like vmlinux-h are therefore set even when
unused by the build.

This also properly asserts that sysupdate depends on importd, and
ensures that vmlinux.h is not taken from the running system in
non-sandboxed builds.
---
 pkgs/os-specific/linux/systemd/default.nix | 294 ++++++++++-----------
 1 file changed, 137 insertions(+), 157 deletions(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 769f3fc14135..2d18eb4682eb 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -193,7 +193,7 @@ assert withHomed -> withCryptsetup;
 assert withHomed -> withPam;
 assert withHomed -> withOpenSSL;
 assert withFido2 -> withOpenSSL;
-assert withSysupdate -> withOpenSSL;
+assert withSysupdate -> withImportd;
 assert withNsresourced -> withLibBPF;
 assert withMountfsd -> withLibBPF;
 assert withImportd -> withOpenSSL;
@@ -395,200 +395,180 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
+  # These flags should be kept in the same order as systemd's meson_options.txt
   mesonFlags = [
-    # Options
-
-    # We bump this attribute on every (major) version change to ensure that we
-    # have known-good value for a timestamp that is in the (not so distant)
-    # past. This serves as a lower bound for valid system timestamps during
-    # startup. Systemd will reset the system timestamp if this date is +- 15
-    # years from the system time.
-    # See the systemd v250 release notes for further details:
-    #   https://github.com/systemd/systemd/blob/60e930fc3e6eb8a36fbc184773119eb8d2f30364/NEWS#L258-L266
-    (lib.mesonOption "time-epoch" releaseTimestamp)
-
+    # Build identification
     (lib.mesonOption "version-tag" finalAttrs.version)
+
     (lib.mesonOption "mode" "release")
-    (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
-    (lib.mesonOption "pamconfdir" "${placeholder "out"}/etc/pam.d")
-    (lib.mesonOption "shellprofiledir" "${placeholder "out"}/etc/profile.d")
-    (lib.mesonOption "ntp-servers" "0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
 
+    # Linking of systemd programs
+    (lib.mesonOption "libc" (if stdenv.hostPlatform.isMusl then "musl" else "glibc"))
+
+    # Paths to programs
+    (lib.mesonOption "kexec-path" (lib.optionalString withKexectools "${kexec-tools}/bin/kexec"))
+    (lib.mesonOption "kmod-path" (lib.optionalString withKmod "${kmod}/bin/kmod"))
+    (lib.mesonOption "loadkeys-path" (lib.optionalString withVConsole "${kbd}/bin/loadkeys"))
+    (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
+    (lib.mesonOption "nologin-path" "${lib.getOutput "login" util-linux}/bin/nologin")
+    (lib.mesonOption "setfont-path" (lib.optionalString withVConsole "${kbd}/bin/setfont"))
+    (lib.mesonOption "sulogin-path" "${lib.getOutput "login" util-linux}/bin/sulogin")
+    (lib.mesonOption "swapoff-path" "${lib.getOutput "swap" util-linux}/sbin/swapoff")
+    (lib.mesonOption "swapon-path" "${lib.getOutput "swap" util-linux}/sbin/swapon")
+    (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
+
+    # Various configuration settings
     # /bin/sh is also the upstream default. Explicitly set this so that we're
     # independent of upstream changes to the default.
     (lib.mesonOption "debug-shell" "/bin/sh")
-
     # Use the correct path for Bash for user shells (e.g. used in nspawn and
     # homed), which otherwise defaults to /bin/bash.
     (lib.mesonOption "default-user-shell" "/run/current-system/sw/bin/bash")
-
+    (lib.mesonBool "gshadow" (!stdenv.hostPlatform.isMusl))
+    (lib.mesonBool "log-trace" withLogTrace)
     # Attempts to check /usr/sbin and that fails in macOS sandbox because
     # permission is denied. If /usr/sbin is not a symlink, it defaults to true.
     # We set it to false since stdenv moves sbin/* to bin and creates a symlink,
     # that is, we do not have split bin.
     (lib.mesonOption "split-bin" "false")
+    # We bump this attribute on every (major) version change to ensure that we
+    # have known-good value for a timestamp that is in the (not so distant)
+    # past. This serves as a lower bound for valid system timestamps during
+    # startup. Systemd will reset the system timestamp if this date is +- 15
+    # years from the system time.
+    # See the systemd v250 release notes for further details:
+    #   https://github.com/systemd/systemd/blob/60e930fc3e6eb8a36fbc184773119eb8d2f30364/NEWS#L258-L266
+    (lib.mesonOption "time-epoch" releaseTimestamp)
+
+    # Enablement and installation of components
+    (lib.mesonBool "analyze" withAnalyze)
+    (lib.mesonBool "coredump" withCoredump)
+    (lib.mesonBool "create-log-dirs" false)
+    (lib.mesonBool "efi" withEfi)
+    (lib.mesonBool "firstboot" withFirstboot)
+    (lib.mesonEnable "homed" withHomed)
+    (lib.mesonBool "hostnamed" withHostnamed)
+    (lib.mesonBool "hwdb" withHwdb)
+    (lib.mesonEnable "imds" withImds)
+    (lib.mesonEnable "importd" withImportd)
+    (lib.mesonBool "install-sysconfdir" false)
+    (lib.mesonBool "kernel-install" withKernelInstall)
+    (lib.mesonBool "ldconfig" false)
+    (lib.mesonBool "localed" withLocaled)
+    (lib.mesonBool "logind" withLogind)
+    (lib.mesonBool "machined" withMachined)
+    (lib.mesonBool "mountfsd" withMountfsd)
+    (lib.mesonBool "networkd" withNetworkd)
+    (lib.mesonEnable "nspawn" withNspawn)
+    (lib.mesonBool "nsresourced" withNsresourced)
+    (lib.mesonBool "nss-myhostname" withNss)
+    (lib.mesonEnable "nss-mymachines" (withNss && withMachined))
+    (lib.mesonEnable "nss-resolve" (withNss && withResolved))
+    (lib.mesonBool "nss-systemd" withNss)
+    (lib.mesonBool "oomd" withOomd)
+    (lib.mesonBool "portabled" withPortabled)
+    (lib.mesonBool "quotacheck" false)
+    (lib.mesonEnable "remote" withRemote)
+    (lib.mesonEnable "repart" withRepart)
+    (lib.mesonBool "resolve" withResolved)
+    (lib.mesonBool "sysinstall" withSysinstall)
+    (lib.mesonEnable "sysupdate" withSysupdate)
+    (lib.mesonEnable "sysupdated" withSysupdate)
+    (lib.mesonBool "sysusers" withSysusers)
+    (lib.mesonBool "timedated" withTimedated)
+    (lib.mesonBool "timesyncd" withTimesyncd)
+    (lib.mesonBool "userdb" withUserDb)
+    (lib.mesonEnable "ukify" withUkify)
+    (lib.mesonBool "utmp" withUtmp)
+    (lib.mesonBool "vconsole" withVConsole)
+    (lib.mesonEnable "vmspawn" withVmspawn)
 
-    # D-Bus
+    # Documentation and translations
+    (lib.mesonEnable "man" withMan)
+
+    # Installation paths
     (lib.mesonOption "dbuspolicydir" "${placeholder "out"}/share/dbus-1/system.d")
     (lib.mesonOption "dbussessionservicedir" "${placeholder "out"}/share/dbus-1/services")
     (lib.mesonOption "dbussystemservicedir" "${placeholder "out"}/share/dbus-1/system-services")
-
-    # pkgconfig
-    (lib.mesonOption "pkgconfiglibdir" "${placeholder "dev"}/lib/pkgconfig")
+    (lib.mesonOption "pamconfdir" "${placeholder "out"}/etc/pam.d")
     (lib.mesonOption "pkgconfigdatadir" "${placeholder "dev"}/share/pkgconfig")
+    (lib.mesonOption "pkgconfiglibdir" "${placeholder "dev"}/lib/pkgconfig")
+    # This stops building/installing RPM specific tools.
+    (lib.mesonOption "rpmmacrosdir" "no")
+    (lib.mesonOption "sshconfdir" "")
+    (lib.mesonOption "sshdconfdir" "no")
+    (lib.mesonOption "shellprofiledir" "${placeholder "out"}/etc/profile.d")
 
-    # SBAT
-    (lib.mesonOption "sbat-distro" "nixos")
-    (lib.mesonOption "sbat-distro-summary" "NixOS")
-    (lib.mesonOption "sbat-distro-url" "https://nixos.org/")
-    (lib.mesonOption "sbat-distro-pkgname" pname)
-    (lib.mesonOption "sbat-distro-version" finalAttrs.version)
-
-    # Users
+    # UID/GID allocation and related properties
     (lib.mesonOption "system-uid-max" "999")
     (lib.mesonOption "system-gid-max" "999")
+    (lib.mesonOption "tty-gid" "3") # tty in NixOS has gid 3
 
-    # Login
-    (lib.mesonOption "sulogin-path" "${lib.getOutput "login" util-linux}/bin/sulogin")
-    (lib.mesonOption "nologin-path" "${lib.getOutput "login" util-linux}/bin/nologin")
-
-    # Mount
-    (lib.mesonOption "mount-path" "${lib.getOutput "mount" util-linux}/bin/mount")
-    (lib.mesonOption "umount-path" "${lib.getOutput "mount" util-linux}/bin/umount")
-
-    # Swap
-    (lib.mesonOption "swapon-path" "${lib.getOutput "swap" util-linux}/sbin/swapon")
-    (lib.mesonOption "swapoff-path" "${lib.getOutput "swap" util-linux}/sbin/swapoff")
-
-    # SSH
-    (lib.mesonOption "sshconfdir" "")
-    (lib.mesonOption "sshdconfdir" "no")
-
-    # RPM
-    # This stops building/installing RPM specific tools.
-    (lib.mesonOption "rpmmacrosdir" "no")
+    # DNS/DNSSEC
+    (lib.mesonOption "ntp-servers" "0.nixos.pool.ntp.org 1.nixos.pool.ntp.org 2.nixos.pool.ntp.org 3.nixos.pool.ntp.org")
 
-    # Features
+    # Support for MACs, BPF, and polkit
+    (lib.mesonEnable "apparmor" withApparmor)
+    (lib.mesonEnable "bpf-framework" withLibBPF)
+    (lib.mesonEnable "polkit" withPolkit)
+    (lib.mesonEnable "seccomp" withLibseccomp)
+    (lib.mesonEnable "selinux" withSelinux)
+    (lib.mesonBool "smack" true)
 
-    # Tests
-    (lib.mesonBool "tests" withTests)
-    (lib.mesonEnable "glib" withTests)
+    # Use of various dependencies
+    (lib.mesonEnable "acl" withAcl)
+    (lib.mesonEnable "audit" withAudit)
     (lib.mesonEnable "dbus" withTests)
-
-    # Compression
-    (lib.mesonEnable "bzip2" withCompression)
-    (lib.mesonEnable "lz4" withCompression)
-    (lib.mesonEnable "xz" withCompression)
-    (lib.mesonEnable "zstd" withCompression)
-    (lib.mesonEnable "zlib" withCompression)
-
-    # NSS
-    (lib.mesonEnable "nss-mymachines" (withNss && withMachined))
-    (lib.mesonEnable "nss-resolve" (withNss && withResolved))
-    (lib.mesonBool "nss-myhostname" withNss)
-    (lib.mesonBool "nss-systemd" withNss)
-
-    # Cryptsetup
+    (lib.mesonEnable "elfutils" withCoredump)
+    (lib.mesonEnable "glib" withTests)
+    (lib.mesonEnable "gnutls" false)
+    (lib.mesonBool "idn" (!stdenv.hostPlatform.isMusl))
+    (lib.mesonEnable "kmod" withKmod)
+    (lib.mesonEnable "libarchive" withLibarchive)
     (lib.mesonEnable "libcryptsetup" withCryptsetup)
     (lib.mesonEnable "libcryptsetup-plugins" withCryptsetup)
-    (lib.mesonEnable "p11kit" (withHomed || withCryptsetup))
-
-    # FIDO2
+    (lib.mesonEnable "libcurl" wantCurl)
     (lib.mesonEnable "libfido2" withFido2)
-    (lib.mesonEnable "openssl" withOpenSSL)
-
-    # Password Quality
-    (lib.mesonEnable "pwquality" withPasswordQuality)
-    (lib.mesonEnable "passwdqc" false)
-
-    # Remote
-    (lib.mesonEnable "remote" withRemote)
+    (lib.mesonEnable "libidn2" withLibidn2)
     (lib.mesonEnable "microhttpd" withRemote)
-
+    (lib.mesonEnable "openssl" withOpenSSL)
+    (lib.mesonEnable "p11kit" (withHomed || withCryptsetup))
     (lib.mesonEnable "pam" withPam)
-    (lib.mesonEnable "acl" withAcl)
-    (lib.mesonEnable "audit" withAudit)
-    (lib.mesonEnable "apparmor" withApparmor)
-    (lib.mesonEnable "importd" withImportd)
-    (lib.mesonEnable "imds" withImds)
-    (lib.mesonEnable "homed" withHomed)
-    (lib.mesonEnable "polkit" withPolkit)
-    (lib.mesonEnable "elfutils" withCoredump)
-    (lib.mesonEnable "libcurl" wantCurl)
-    (lib.mesonEnable "libidn2" withLibidn2)
-    (lib.mesonEnable "repart" withRepart)
-    (lib.mesonEnable "sysupdate" withSysupdate)
-    (lib.mesonEnable "sysupdated" withSysupdate)
-    (lib.mesonEnable "seccomp" withLibseccomp)
-    (lib.mesonEnable "selinux" withSelinux)
-    (lib.mesonEnable "tpm2" withTpm2Tss)
+    (lib.mesonEnable "passwdqc" false)
     (lib.mesonEnable "pcre2" withPCRE2)
-    (lib.mesonEnable "bpf-framework" withLibBPF)
-    (lib.mesonEnable "bootloader" withBootloader)
-    (lib.mesonEnable "ukify" withUkify)
-    (lib.mesonEnable "kmod" withKmod)
+    (lib.mesonEnable "pwquality" withPasswordQuality)
     (lib.mesonEnable "qrencode" withQrencode)
-    (lib.mesonEnable "vmspawn" withVmspawn)
-    (lib.mesonEnable "libarchive" withLibarchive)
+    (lib.mesonEnable "tpm2" withTpm2Tss)
+    (lib.mesonOption "vmlinux-h" (if vmlinux-btf != null then "provided" else "disabled"))
+    (lib.mesonOption "vmlinux-h-path" (
+      lib.optionalString (vmlinux-btf != null) "${vmlinux-btf}/vmlinux.h"
+    ))
     (lib.mesonEnable "xenctrl" false)
-    (lib.mesonEnable "gnutls" false)
     (lib.mesonEnable "xkbcommon" false)
-    (lib.mesonEnable "man" withMan)
-    (lib.mesonEnable "nspawn" withNspawn)
 
-    (lib.mesonBool "vconsole" withVConsole)
-    (lib.mesonBool "analyze" withAnalyze)
-    (lib.mesonBool "logind" withLogind)
-    (lib.mesonBool "localed" withLocaled)
-    (lib.mesonBool "hostnamed" withHostnamed)
-    (lib.mesonBool "machined" withMachined)
-    (lib.mesonBool "networkd" withNetworkd)
-    (lib.mesonBool "oomd" withOomd)
-    (lib.mesonBool "portabled" withPortabled)
-    (lib.mesonBool "hwdb" withHwdb)
-    (lib.mesonBool "timedated" withTimedated)
-    (lib.mesonBool "timesyncd" withTimesyncd)
-    (lib.mesonBool "nsresourced" withNsresourced)
-    (lib.mesonBool "mountfsd" withMountfsd)
-    (lib.mesonBool "userdb" withUserDb)
-    (lib.mesonBool "coredump" withCoredump)
-    (lib.mesonBool "firstboot" withFirstboot)
-    (lib.mesonBool "resolve" withResolved)
-    (lib.mesonBool "sysinstall" withSysinstall)
-    (lib.mesonBool "sysusers" withSysusers)
-    (lib.mesonBool "efi" withEfi)
-    (lib.mesonBool "utmp" withUtmp)
-    (lib.mesonBool "log-trace" withLogTrace)
-    (lib.mesonBool "kernel-install" withKernelInstall)
-    (lib.mesonBool "quotacheck" false)
-    (lib.mesonBool "ldconfig" false)
-    (lib.mesonBool "install-sysconfdir" false)
-    (lib.mesonBool "create-log-dirs" false)
-    (lib.mesonBool "smack" true)
+    # Support for compression algorithms
+    (lib.mesonEnable "zlib" withCompression)
+    (lib.mesonEnable "bzip2" withCompression)
+    (lib.mesonEnable "xz" withCompression)
+    (lib.mesonEnable "lz4" withCompression)
+    (lib.mesonEnable "zstd" withCompression)
+
+    # Bootloader options
+    (lib.mesonEnable "bootloader" withBootloader)
+    (lib.mesonOption "sbat-distro" "nixos")
+    (lib.mesonOption "sbat-distro-summary" "NixOS")
+    (lib.mesonOption "sbat-distro-pkgname" pname)
+    (lib.mesonOption "sbat-distro-version" finalAttrs.version)
+    (lib.mesonOption "sbat-distro-url" "https://nixos.org/")
+
+    (lib.mesonOption "bashcompletiondir" (lib.optionalString (!withShellCompletions) "no"))
+    (lib.mesonOption "zshcompletiondir" (lib.optionalString (!withShellCompletions) "no"))
+
+    # Tests
+    (lib.mesonBool "tests" withTests)
+
+    # Meson built-in options
     (lib.mesonBool "b_pie" true)
-  ]
-  ++ lib.optionals (withLibBPF && vmlinux-btf != null) [
-    (lib.mesonOption "vmlinux-h" "provided")
-    (lib.mesonOption "vmlinux-h-path" "${vmlinux-btf}/vmlinux.h")
-  ]
-  ++ lib.optionals withVConsole [
-    (lib.mesonOption "loadkeys-path" "${kbd}/bin/loadkeys")
-    (lib.mesonOption "setfont-path" "${kbd}/bin/setfont")
-  ]
-  ++ lib.optionals withKexectools [
-    (lib.mesonOption "kexec-path" "${kexec-tools}/bin/kexec")
-  ]
-  ++ lib.optionals withKmod [
-    (lib.mesonOption "kmod-path" "${kmod}/bin/kmod")
-  ]
-  ++ lib.optionals (withShellCompletions == false) [
-    (lib.mesonOption "bashcompletiondir" "no")
-    (lib.mesonOption "zshcompletiondir" "no")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isMusl [
-    (lib.mesonOption "libc" "musl")
-    (lib.mesonBool "gshadow" false)
-    (lib.mesonBool "idn" false)
   ];
   preConfigure = ''
     substituteInPlace src/libsystemd/sd-journal/catalog.c \
