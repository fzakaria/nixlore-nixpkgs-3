From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] openssh: move to pkgs/by-name
Date: Mon, 28 Dec 2026 23:21:37 +0000
Message-ID: <608718.patch.49d5b7c722ba@nixpkgs.nixlore.dev>
In-Reply-To: <608718@nixpkgs.nixlore.dev>
References: <608718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608718/commits/49d5b7c722ba2409d436a44421e6a3476580ede4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228232137.lXDA5zeRRoovKpN1U72YPUwJpXHySO3-N5XyzZF5qmk@z>

Signed-off-by: Anish Pallati <i@anish.land>
---
 .../op/openssh/dont_create_privsep_path.patch |  12 +
 pkgs/by-name/op/openssh/generic.nix           | 331 +++++++++++++++++
 pkgs/by-name/op/openssh/gssapi.nix            |  14 +
 pkgs/by-name/op/openssh/hpn.nix               |  45 +++
 pkgs/by-name/op/openssh/locale_archive.patch  |  15 +
 pkgs/by-name/op/openssh/package.nix           |  13 +
 .../openssh/seccomp-allow-map-noreserve.patch |  34 ++
 pkgs/by-name/op/openssh/ssh-keysign-8.5.patch |  24 ++
 pkgs/tools/networking/openssh/common.nix      | 332 ------------------
 pkgs/tools/networking/openssh/default.nix     |  85 -----
 .../openssh/dont_create_privsep_path.patch    |  12 -
 .../networking/openssh/locale_archive.patch   |  15 -
 .../openssh/seccomp-allow-map-noreserve.patch |  34 --
 .../networking/openssh/ssh-keysign-8.5.patch  |  24 --
 pkgs/top-level/all-packages.nix               |   6 +-
 15 files changed, 491 insertions(+), 505 deletions(-)
 create mode 100644 pkgs/by-name/op/openssh/dont_create_privsep_path.patch
 create mode 100644 pkgs/by-name/op/openssh/generic.nix
 create mode 100644 pkgs/by-name/op/openssh/gssapi.nix
 create mode 100644 pkgs/by-name/op/openssh/hpn.nix
 create mode 100644 pkgs/by-name/op/openssh/locale_archive.patch
 create mode 100644 pkgs/by-name/op/openssh/package.nix
 create mode 100644 pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch
 create mode 100644 pkgs/by-name/op/openssh/ssh-keysign-8.5.patch
 delete mode 100644 pkgs/tools/networking/openssh/common.nix
 delete mode 100644 pkgs/tools/networking/openssh/default.nix
 delete mode 100644 pkgs/tools/networking/openssh/dont_create_privsep_path.patch
 delete mode 100644 pkgs/tools/networking/openssh/locale_archive.patch
 delete mode 100644 pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch
 delete mode 100644 pkgs/tools/networking/openssh/ssh-keysign-8.5.patch

diff --git a/pkgs/by-name/op/openssh/dont_create_privsep_path.patch b/pkgs/by-name/op/openssh/dont_create_privsep_path.patch
new file mode 100644
index 000000000000..23f3ab67a087
--- /dev/null
+++ b/pkgs/by-name/op/openssh/dont_create_privsep_path.patch
@@ -0,0 +1,12 @@
+diff --git i/Makefile.in w/Makefile.in
+index 04e1c8e5..9bd5d01b 100644
+--- i/Makefile.in
++++ w/Makefile.in
+@@ -329,7 +329,6 @@ install-files:
+ 	$(MKDIR_P) $(DESTDIR)$(mandir)/$(mansubdir)5
+ 	$(MKDIR_P) $(DESTDIR)$(mandir)/$(mansubdir)8
+ 	$(MKDIR_P) $(DESTDIR)$(libexecdir)
+-	$(MKDIR_P) -m 0755 $(DESTDIR)$(PRIVSEP_PATH)
+ 	$(INSTALL) -m 0755 $(STRIP_OPT) ssh$(EXEEXT) $(DESTDIR)$(bindir)/ssh$(EXEEXT)
+ 	$(INSTALL) -m 0755 $(STRIP_OPT) scp$(EXEEXT) $(DESTDIR)$(bindir)/scp$(EXEEXT)
+ 	$(INSTALL) -m 0755 $(STRIP_OPT) ssh-add$(EXEEXT) $(DESTDIR)$(bindir)/ssh-add$(EXEEXT)
diff --git a/pkgs/by-name/op/openssh/generic.nix b/pkgs/by-name/op/openssh/generic.nix
new file mode 100644
index 000000000000..bd9c9932022d
--- /dev/null
+++ b/pkgs/by-name/op/openssh/generic.nix
@@ -0,0 +1,331 @@
+{
+  pname,
+  version,
+  hash,
+  extraDesc ? "",
+  extraPatches ? _: [ ],
+  extraConfigureFlags ? [ ],
+  maintainers ? _: [ ],
+}:
+
+{
+  lib,
+  stdenv,
+  # This *is* correct, though unusual. as a way of getting krb5-config from the
+  # package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
+  pkgs,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  withAudit ? false,
+  audit,
+  libcap_ng,
+  zlib,
+  openssl,
+  softhsm,
+  libedit,
+  ldns,
+  pkg-config,
+  pam,
+  libredirect,
+  etcDir ? "/etc/ssh",
+  withKerberos ? false,
+  withLdns ? false,
+  withSelinux ? false,
+  libselinux,
+  bashNonInteractive,
+  krb5,
+  libfido2,
+  libxcrypt,
+  hostname,
+  nixosTests,
+  withSecurityKey ? !stdenv.hostPlatform.isStatic,
+  withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl && withSecurityKey,
+  withPAM ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
+  # Attempts to mlock the entire sshd process on startup to prevent swapping.
+  # Currently disabled when PAM support is enabled due to crashes
+  # See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1103418
+  withLinuxMemlock ? (stdenv.hostPlatform.isLinux && !withPAM),
+  linkOpenssl ? true,
+  isNixos ? stdenv.hostPlatform.isLinux,
+}:
+
+# libaudit support requires Linux
+assert withAudit -> stdenv.hostPlatform.isLinux;
+
+# FIDO support requires SK support
+assert withFIDO -> withSecurityKey;
+
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src =
+    let
+      # 10.7p2 was released as openssh-10.7p1.tar.gz
+      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
+      tarballVersion = if finalAttrs.version == "10.7p2" then "10.7p1" else finalAttrs.version;
+    in
+    fetchurl {
+      url = "mirror://openbsd/OpenSSH/portable/openssh-${tarballVersion}.tar.gz";
+      inherit hash;
+    };
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  patches = [
+    # Making openssh pass the LOCALE_ARCHIVE variable to the forked session processes,
+    # so the session 'bash' will receive the proper locale archive, and thus process
+    # UTF-8 properly.
+    ./locale_archive.patch
+
+    # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
+    ./dont_create_privsep_path.patch
+
+    # Use ssh-keysign from PATH
+    # ssh-keysign is used for host-based authentication, and is designed to be used
+    # as SUID-root program. OpenSSH defaults to referencing it from libexec, which
+    # cannot be made SUID in Nix.
+    ./ssh-keysign-8.5.patch
+  ]
+  ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
+    # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
+    (fetchpatch {
+      name = "openssh-auth-passwd-include-stdlib.patch";
+      url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
+      hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
+    })
+
+    # Allow sshd to work with alternative memory allocators in 10.6p2.
+    ./seccomp-allow-map-noreserve.patch
+  ]
+  ++ extraPatches fetchpatch;
+
+  postPatch =
+    # On Hydra this makes installation fail (sometimes?),
+    # and nix store doesn't allow such fancy permission bits anyway.
+    ''
+      substituteInPlace Makefile.in --replace-fail '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
+    '';
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ]
+  # This is not the same as the krb5 from the inputs! pkgs.krb5 is
+  # needed here to access krb5-config in order to cross compile. See:
+  # https://github.com/NixOS/nixpkgs/pull/107606
+  ++ lib.optional withKerberos pkgs.krb5;
+  buildInputs = [
+    zlib
+    libedit
+  ]
+  ++ [ (if linkOpenssl then openssl else libxcrypt) ]
+  ++ lib.optional withFIDO libfido2
+  ++ lib.optional withKerberos krb5
+  ++ lib.optional withLdns ldns
+  ++ lib.optional withPAM pam
+  ++ lib.optional withSelinux libselinux
+  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
+  ++ lib.optionals withAudit [
+    audit
+    libcap_ng
+  ];
+
+  preConfigure = ''
+    # Setting LD causes `configure' and `make' to disagree about which linker
+    # to use: `configure' wants `gcc', but `make' wants `ld'.
+    unset LD
+  '';
+
+  env =
+    lib.optionalAttrs isNixos {
+      # openssh calls passwd to allow the user to reset an expired password, but nixos
+      # doesn't ship it at /usr/bin/passwd.
+      PATH_PASSWD_PROG = "/run/wrappers/bin/passwd";
+    }
+    // lib.optionalAttrs stdenv.hostPlatform.isStatic {
+      NIX_LDFLAGS = lib.concatStringsSep " " (
+        lib.optional withKerberos "-lkeyutils"
+        ++ lib.optional withLdns "-lcrypto"
+        ++ lib.optionals withAudit [
+          "-laudit"
+          "-lcap-ng"
+        ]
+      );
+    };
+
+  # I set --disable-strip because later we strip anyway. And it fails to strip
+  # properly when cross building.
+  configureFlags = [
+    "--sbindir=\${out}/bin"
+    "--localstatedir=/var"
+    "--with-pid-dir=/run"
+    "--with-mantype=doc"
+    "--with-libedit=yes"
+    "--disable-strip"
+    (lib.withFeature withPAM "pam")
+  ]
+  ++ lib.optional (etcDir != null) "--sysconfdir=${etcDir}"
+  ++ lib.optional (!withSecurityKey) "--disable-security-key"
+  ++ lib.optional withFIDO "--with-security-key-builtin=yes"
+  ++ lib.optional withKerberos (
+    assert krb5 != null;
+    "--with-kerberos5=${lib.getDev krb5}"
+  )
+  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
+  ++ lib.optional (!linkOpenssl) "--without-openssl"
+  ++ lib.optional withLdns (
+    if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
+  )
+  ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
+  ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
+  ++ lib.optional withAudit "--with-audit=linux"
+  ++ lib.optional withSelinux "--with-selinux"
+  ++ extraConfigureFlags;
+
+  buildFlags = [ "SSH_KEYSIGN=ssh-keysign" ];
+
+  enableParallelBuilding = true;
+
+  doCheck = false;
+  enableParallelChecking = false;
+  nativeCheckInputs = [
+    openssl
+  ]
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
+  ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
+
+  preCheck = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
+    ''
+      # construct a dummy HOME
+      export HOME=$(realpath ../dummy-home)
+      mkdir -p ~/.ssh
+
+      # construct a dummy /etc/passwd file for the sshd under test
+      # to use to look up the connecting user
+      DUMMY_PASSWD=$(realpath ../dummy-passwd)
+      cat > $DUMMY_PASSWD <<EOF
+      $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
+      EOF
+
+      # we need to NIX_REDIRECTS /etc/passwd both for processes
+      # invoked directly and those invoked by the "remote" session
+      cat > ~/.ssh/environment.base <<EOF
+      NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
+      ${lib.optionalString (!stdenv.hostPlatform.isStatic) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
+      EOF
+
+      # use an ssh environment file to ensure environment is set
+      # up appropriately for build environment even when no shell
+      # is invoked by the ssh session. otherwise the PATH will
+      # only contain default unix paths like /bin which we don't
+      # have in our build environment
+      cat - regress/test-exec.sh > regress/test-exec.sh.new <<EOF
+      cp $HOME/.ssh/environment.base $HOME/.ssh/environment
+      echo "PATH=\$PATH" >> $HOME/.ssh/environment
+      EOF
+      mv regress/test-exec.sh.new regress/test-exec.sh
+
+      # explicitly enable the PermitUserEnvironment feature
+      substituteInPlace regress/test-exec.sh \
+        --replace-fail \
+          'cat << EOF > $OBJ/sshd_config' \
+          $'cat << EOF > $OBJ/sshd_config\n\tPermitUserEnvironment yes'
+
+      # some tests want to use files under /bin as example files
+      for f in regress/sftp-cmds.sh regress/forwarding.sh; do
+        substituteInPlace $f --replace-fail '/bin' "$(dirname $(type -p ls))"
+      done
+
+      # set up NIX_REDIRECTS for direct invocations
+      set -a; source ~/.ssh/environment.base; set +a
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) ''
+      # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
+      substituteInPlace regress/test-exec.sh \
+        --replace-fail /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
+    ''
+  );
+  # integration tests hard to get working on darwin with its shaky
+  # sandbox
+  # t-exec tests fail on musl
+  checkTarget =
+    lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) [
+      "t-exec"
+      "extra-tests"
+    ]
+    # other tests are less demanding of the environment
+    ++ [
+      "unit"
+      "file-tests"
+      "interop-tests"
+    ];
+
+  postInstall = ''
+    # Install ssh-copy-id, it's very useful.
+    cp contrib/ssh-copy-id $out/bin/
+    chmod +x $out/bin/ssh-copy-id
+    cp contrib/ssh-copy-id.1 $man/share/man/man1/
+  '';
+
+  installTargets = [ "install-nokeys" ];
+  installFlags = [
+    "sysconfdir=\${out}/etc/ssh"
+  ];
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    for binary in ssh sshd; do
+      $out/bin/$binary -V 2>&1 | grep -P "$(printf '^OpenSSH_\\Q%s\\E,' "$version")"
+    done
+  '';
+
+  passthru = {
+    inherit withKerberos;
+    tests =
+      let
+        withThisSsh =
+          test:
+          test.extendNixOS {
+            module = {
+              services.openssh.package = lib.mkForce finalAttrs.finalPackage;
+            };
+          };
+      in
+      {
+        borgbackup-integration = withThisSsh nixosTests.borgbackup;
+        nixosTest = withThisSsh nixosTests.openssh;
+        nixosTest-jemalloc = withThisSsh nixosTests.openssh-jemalloc;
+        nixosTest-mimalloc = withThisSsh nixosTests.openssh-mimalloc;
+        initrd-network-openssh = withThisSsh nixosTests.systemd-initrd-networkd-ssh;
+        openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
+          pname = previousAttrs.pname + "-test";
+          doCheck = true;
+        });
+      };
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Implementation of the SSH protocol${extraDesc}";
+    homepage = "https://www.openssh.com/";
+    changelog = "https://www.openssh.com/releasenotes.html";
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    maintainers = maintainers lib;
+    teams = [ lib.teams.security-review ];
+    mainProgram = "ssh";
+    identifiers.cpeParts = {
+      vendor = "openbsd";
+      product = "openssh";
+      version = lib.head (lib.splitString "p" finalAttrs.version);
+      update = "p${lib.last (lib.splitString "p" finalAttrs.version)}";
+    };
+  };
+})
diff --git a/pkgs/by-name/op/openssh/gssapi.nix b/pkgs/by-name/op/openssh/gssapi.nix
new file mode 100644
index 000000000000..2a1736022141
--- /dev/null
+++ b/pkgs/by-name/op/openssh/gssapi.nix
@@ -0,0 +1,14 @@
+import ./generic.nix {
+  pname = "openssh-with-gssapi";
+  version = "10.6p2";
+  hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+  extraDesc = " with GSSAPI support";
+
+  extraPatches = fetchpatch: [
+    (fetchpatch {
+      name = "gssapi.patch";
+      url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.6p1-1/debian/patches/gssapi.patch";
+      hash = "sha256-/gxGxXHyXo4xJXdoZiGSvKfej3Uws1vuzZUZXgZ2UwY=";
+    })
+  ];
+}
diff --git a/pkgs/by-name/op/openssh/hpn.nix b/pkgs/by-name/op/openssh/hpn.nix
new file mode 100644
index 000000000000..be5d7b1b1698
--- /dev/null
+++ b/pkgs/by-name/op/openssh/hpn.nix
@@ -0,0 +1,45 @@
+import ./generic.nix {
+  pname = "openssh-with-hpn";
+  version = "10.6p2";
+  hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
+  extraDesc = " with high performance networking patches";
+
+  extraPatches =
+    fetchpatch:
+    let
+      urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b8d0a9401efe21977c43c0f60cf534042a070f56/security/openssh-portable/files";
+      noBlocklistdHpnGluePatch = "${urlBase}/extra-patch-no-blocklistd-hpn-glue";
+      hpnPatch = "${urlBase}/extra-patch-hpn";
+    in
+    [
+      # the blocklistd patch from FreeBSD ports is now required for HPN,
+      # unless we apply this HPN glue patch
+      (fetchpatch {
+        name = "ssh-no-blocklistd-hpn-glue.patch";
+        url = noBlocklistdHpnGluePatch;
+        extraPrefix = "";
+        hash = "sha256-QiPBQrcAQfFaFoTxY+mHoRO39+WTN1xTObEfE0i4mBM=";
+      })
+
+      # HPN Patch from FreeBSD ports
+      (fetchpatch {
+        name = "ssh-hpn-wo-channels.patch";
+        url = hpnPatch;
+        stripLen = 1;
+        excludes = [ "channels.c" ];
+        hash = "sha256-ZUDAELNCm71+/EzOwoGjvy6tt/HuIuum3DwfPL7ALsQ=";
+      })
+
+      (fetchpatch {
+        name = "ssh-hpn-channels.patch";
+        url = hpnPatch;
+        extraPrefix = "";
+        includes = [ "channels.c" ];
+        hash = "sha256-pDLUbjv5XIyByEbiRAXC3WMUPKmn15af1stVmcvr7fE=";
+      })
+    ];
+
+  extraConfigureFlags = [ "--with-hpn" ];
+
+  maintainers = lib: with lib.maintainers; [ abbe ];
+}
diff --git a/pkgs/by-name/op/openssh/locale_archive.patch b/pkgs/by-name/op/openssh/locale_archive.patch
new file mode 100644
index 000000000000..cfb27ffaa5b0
--- /dev/null
+++ b/pkgs/by-name/op/openssh/locale_archive.patch
@@ -0,0 +1,15 @@
+diff --git i/session.c w/session.c
+index e32c35c3..da3594ec 100644
+--- i/session.c
++++ w/session.c
+@@ -1057,6 +1057,10 @@ do_setup_env(struct ssh *ssh, Session *s, const char *shell)
+ 		    auth_sock_name);
+ 
+ 
++	/* NixOS path to the glibc locale archive, to be set in the systemd job */
++	if (getenv("LOCALE_ARCHIVE"))
++		child_set_env(&env, &envsize, "LOCALE_ARCHIVE", getenv("LOCALE_ARCHIVE"));
++
+ 	/* Set custom environment options from pubkey authentication. */
+ 	if (options.permit_user_env) {
+ 		for (n = 0 ; n < auth_opts->nenv; n++) {
diff --git a/pkgs/by-name/op/openssh/package.nix b/pkgs/by-name/op/openssh/package.nix
new file mode 100644
index 000000000000..e20aa198a34e
--- /dev/null
+++ b/pkgs/by-name/op/openssh/package.nix
@@ -0,0 +1,13 @@
+import ./generic.nix {
+  pname = "openssh";
+  version = "10.7p2";
+  hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
+
+  maintainers =
+    lib: with lib.maintainers; [
+      das_j
+      helsinki-Jo
+      numinit
+      philiptaron
+    ];
+}
diff --git a/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch b/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch
new file mode 100644
index 000000000000..cc7b0a8dc39e
--- /dev/null
+++ b/pkgs/by-name/op/openssh/seccomp-allow-map-noreserve.patch
@@ -0,0 +1,34 @@
+From a9dca063b0f17cf9b5d2816124ba03601f8bb0d6 Mon Sep 17 00:00:00 2001
+From: Cathal Mullan <contact@cathal.dev>
+Date: Thu, 3 Dec 2026 00:57:26 +0000
+Subject: [PATCH] seccomp sandbox: allow MAP_NORESERVE in mmap(2)
+
+Allocators such as Jemalloc and Scudo pass MAP_NORESERVE to mmap(2),
+which fails with EINVAL during preauth.
+
+Based on a prior patch by <ajordanr@google.com>:
+https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-December/041095.html
+
+Co-authored-by: Jordan R Abrahams-Whitehead <ajordanr@google.com>
+--- a/sandbox-seccomp-filter.c
++++ b/sandbox-seccomp-filter.c
+@@ -191,11 +191,14 @@
+ #endif /* __NR_futex || __NR_futex_time64 */
+ 
+ #if defined(__NR_mmap) || defined(__NR_mmap2)
+-# ifdef MAP_FIXED_NOREPLACE
+-#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED|MAP_FIXED_NOREPLACE
+-# else
+-#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED
+-# endif /* MAP_FIXED_NOREPLACE */
++# ifndef MAP_FIXED_NOREPLACE
++#  define MAP_FIXED_NOREPLACE 0
++# endif
++# ifndef MAP_NORESERVE
++#  define MAP_NORESERVE 0
++# endif
++# define SC_MMAP_FLAGS (MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED| \
++	MAP_FIXED_NOREPLACE|MAP_NORESERVE)
+ /* Use this for both __NR_mmap and __NR_mmap2 variants */
+ # define SC_MMAP(_nr) \
+ 	SC_DENY_UNLESS_ARG_MASK(_nr, 3, SC_MMAP_FLAGS, EINVAL), \
diff --git a/pkgs/by-name/op/openssh/ssh-keysign-8.5.patch b/pkgs/by-name/op/openssh/ssh-keysign-8.5.patch
new file mode 100644
index 000000000000..67c45b6b7d89
--- /dev/null
+++ b/pkgs/by-name/op/openssh/ssh-keysign-8.5.patch
@@ -0,0 +1,24 @@
+diff --git a/pathnames.h b/pathnames.h
+index cb44caa4..354fdf05 100644
+--- a/pathnames.h
++++ b/pathnames.h
+@@ -124,7 +124,7 @@
+ 
+ /* Location of ssh-keysign for hostbased authentication */
+ #ifndef _PATH_SSH_KEY_SIGN
+-#define _PATH_SSH_KEY_SIGN		"/usr/libexec/ssh-keysign"
++#define _PATH_SSH_KEY_SIGN		"ssh-keysign"
+ #endif
+ 
+ /* Location of ssh-pkcs11-helper to support keys in tokens */
+--- a/sshconnect2.c
++++ b/sshconnect2.c
+@@ -2021,7 +2021,7 @@
+ 
+ 		debug3_f("[child] pid=%ld, exec %s",
+ 		    (long)getpid(), _PATH_SSH_KEY_SIGN);
+-		execl(_PATH_SSH_KEY_SIGN, _PATH_SSH_KEY_SIGN, (char *)NULL);
++		execlp(_PATH_SSH_KEY_SIGN, _PATH_SSH_KEY_SIGN, (char *)NULL);
+ 		fatal_f("exec(%s): %s", _PATH_SSH_KEY_SIGN,
+ 		    strerror(errno));
+ 	}
diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
deleted file mode 100644
index f6ac8f8347e3..000000000000
--- a/pkgs/tools/networking/openssh/common.nix
+++ /dev/null
@@ -1,332 +0,0 @@
-{
-  pname,
-  version,
-  hash,
-  extraDesc ? "",
-  extraPatches ? [ ],
-  extraConfigureFlags ? [ ],
-  extraMeta ? { },
-}:
-
-{
-  lib,
-  stdenv,
-  # This *is* correct, though unusual. as a way of getting krb5-config from the
-  # package without splicing See: https://github.com/NixOS/nixpkgs/pull/107606
-  pkgs,
-  fetchurl,
-  fetchpatch,
-  autoreconfHook,
-  withAudit ? false,
-  audit,
-  libcap_ng,
-  zlib,
-  openssl,
-  softhsm,
-  libedit,
-  ldns,
-  pkg-config,
-  pam,
-  libredirect,
-  etcDir ? "/etc/ssh",
-  withKerberos ? false,
-  withLdns ? false,
-  withSelinux ? false,
-  libselinux,
-  bashNonInteractive,
-  krb5,
-  libfido2,
-  libxcrypt,
-  hostname,
-  nixosTests,
-  withSecurityKey ? !stdenv.hostPlatform.isStatic,
-  withFIDO ? stdenv.hostPlatform.isUnix && !stdenv.hostPlatform.isMusl && withSecurityKey,
-  withPAM ? stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isStatic,
-  # Attempts to mlock the entire sshd process on startup to prevent swapping.
-  # Currently disabled when PAM support is enabled due to crashes
-  # See https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=1103418
-  withLinuxMemlock ? (stdenv.hostPlatform.isLinux && !withPAM),
-  linkOpenssl ? true,
-  isNixos ? stdenv.hostPlatform.isLinux,
-}:
-
-# libaudit support requires Linux
-assert withAudit -> stdenv.hostPlatform.isLinux;
-
-# FIDO support requires SK support
-assert withFIDO -> withSecurityKey;
-
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname version;
-
-  src =
-    let
-      # 10.7p2 was released as openssh-10.7p1.tar.gz
-      # https://lists.mindrot.org/pipermail/openssh-unix-dev/2026-December/043044.html
-      tarballVersion = if finalAttrs.version == "10.7p2" then "10.7p1" else finalAttrs.version;
-    in
-    fetchurl {
-      url = "mirror://openbsd/OpenSSH/portable/openssh-${tarballVersion}.tar.gz";
-      inherit hash;
-    };
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  patches = [
-    # Making openssh pass the LOCALE_ARCHIVE variable to the forked session processes,
-    # so the session 'bash' will receive the proper locale archive, and thus process
-    # UTF-8 properly.
-    ./locale_archive.patch
-
-    # See discussion in https://github.com/NixOS/nixpkgs/pull/16966
-    ./dont_create_privsep_path.patch
-
-    # Use ssh-keysign from PATH
-    # ssh-keysign is used for host-based authentication, and is designed to be used
-    # as SUID-root program. OpenSSH defaults to referencing it from libexec, which
-    # cannot be made SUID in Nix.
-    ./ssh-keysign-8.5.patch
-  ]
-  ++ lib.optionals (lib.versions.majorMinor finalAttrs.version == "10.6") [
-    # Fix the build with --without-openssl (linkOpenssl = false) in 10.6p2.
-    (fetchpatch {
-      name = "openssh-auth-passwd-include-stdlib.patch";
-      url = "https://github.com/openssh/openssh-portable/commit/102bee7f3a873b39784c909ba238c90b0b4c395f.patch";
-      hash = "sha256-78EBwPsR5NREMGQYvfFLBeW6p4AyrnMs8rEGwdiTt0g=";
-    })
-
-    # Allow sshd to work with alternative memory allocators in 10.6p2.
-    ./seccomp-allow-map-noreserve.patch
-  ]
-  ++ extraPatches;
-
-  postPatch =
-    # On Hydra this makes installation fail (sometimes?),
-    # and nix store doesn't allow such fancy permission bits anyway.
-    ''
-      substituteInPlace Makefile.in --replace-fail '$(INSTALL) -m 4711' '$(INSTALL) -m 0711'
-    '';
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ]
-  # This is not the same as the krb5 from the inputs! pkgs.krb5 is
-  # needed here to access krb5-config in order to cross compile. See:
-  # https://github.com/NixOS/nixpkgs/pull/107606
-  ++ lib.optional withKerberos pkgs.krb5;
-  buildInputs = [
-    zlib
-    libedit
-  ]
-  ++ [ (if linkOpenssl then openssl else libxcrypt) ]
-  ++ lib.optional withFIDO libfido2
-  ++ lib.optional withKerberos krb5
-  ++ lib.optional withLdns ldns
-  ++ lib.optional withPAM pam
-  ++ lib.optional withSelinux libselinux
-  ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform bashNonInteractive) bashNonInteractive
-  ++ lib.optionals withAudit [
-    audit
-    libcap_ng
-  ];
-
-  preConfigure = ''
-    # Setting LD causes `configure' and `make' to disagree about which linker
-    # to use: `configure' wants `gcc', but `make' wants `ld'.
-    unset LD
-  '';
-
-  env =
-    lib.optionalAttrs isNixos {
-      # openssh calls passwd to allow the user to reset an expired password, but nixos
-      # doesn't ship it at /usr/bin/passwd.
-      PATH_PASSWD_PROG = "/run/wrappers/bin/passwd";
-    }
-    // lib.optionalAttrs stdenv.hostPlatform.isStatic {
-      NIX_LDFLAGS = lib.concatStringsSep " " (
-        lib.optional withKerberos "-lkeyutils"
-        ++ lib.optional withLdns "-lcrypto"
-        ++ lib.optionals withAudit [
-          "-laudit"
-          "-lcap-ng"
-        ]
-      );
-    };
-
-  # I set --disable-strip because later we strip anyway. And it fails to strip
-  # properly when cross building.
-  configureFlags = [
-    "--sbindir=\${out}/bin"
-    "--localstatedir=/var"
-    "--with-pid-dir=/run"
-    "--with-mantype=doc"
-    "--with-libedit=yes"
-    "--disable-strip"
-    (lib.withFeature withPAM "pam")
-  ]
-  ++ lib.optional (etcDir != null) "--sysconfdir=${etcDir}"
-  ++ lib.optional (!withSecurityKey) "--disable-security-key"
-  ++ lib.optional withFIDO "--with-security-key-builtin=yes"
-  ++ lib.optional withKerberos (
-    assert krb5 != null;
-    "--with-kerberos5=${lib.getDev krb5}"
-  )
-  ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-libutil"
-  ++ lib.optional (!linkOpenssl) "--without-openssl"
-  ++ lib.optional withLdns (
-    if lib.versionAtLeast finalAttrs.version "10.7" then "--with-experimental-ldns" else "--with-ldns"
-  )
-  ++ lib.optional stdenv.hostPlatform.isOpenBSD "--with-bsd-auth"
-  ++ lib.optional withLinuxMemlock "--with-linux-memlock-onfault"
-  ++ lib.optional withAudit "--with-audit=linux"
-  ++ lib.optional withSelinux "--with-selinux"
-  ++ extraConfigureFlags;
-
-  buildFlags = [ "SSH_KEYSIGN=ssh-keysign" ];
-
-  enableParallelBuilding = true;
-
-  doCheck = false;
-  enableParallelChecking = false;
-  nativeCheckInputs = [
-    openssl
-  ]
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin) hostname
-  ++ lib.optional (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) softhsm;
-
-  preCheck = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) (
-    ''
-      # construct a dummy HOME
-      export HOME=$(realpath ../dummy-home)
-      mkdir -p ~/.ssh
-
-      # construct a dummy /etc/passwd file for the sshd under test
-      # to use to look up the connecting user
-      DUMMY_PASSWD=$(realpath ../dummy-passwd)
-      cat > $DUMMY_PASSWD <<EOF
-      $(whoami)::$(id -u):$(id -g)::$HOME:$SHELL
-      EOF
-
-      # we need to NIX_REDIRECTS /etc/passwd both for processes
-      # invoked directly and those invoked by the "remote" session
-      cat > ~/.ssh/environment.base <<EOF
-      NIX_REDIRECTS=/etc/passwd=$DUMMY_PASSWD
-      ${lib.optionalString (!stdenv.hostPlatform.isStatic) "LD_PRELOAD=${libredirect}/lib/libredirect.so"}
-      EOF
-
-      # use an ssh environment file to ensure environment is set
-      # up appropriately for build environment even when no shell
-      # is invoked by the ssh session. otherwise the PATH will
-      # only contain default unix paths like /bin which we don't
-      # have in our build environment
-      cat - regress/test-exec.sh > regress/test-exec.sh.new <<EOF
-      cp $HOME/.ssh/environment.base $HOME/.ssh/environment
-      echo "PATH=\$PATH" >> $HOME/.ssh/environment
-      EOF
-      mv regress/test-exec.sh.new regress/test-exec.sh
-
-      # explicitly enable the PermitUserEnvironment feature
-      substituteInPlace regress/test-exec.sh \
-        --replace-fail \
-          'cat << EOF > $OBJ/sshd_config' \
-          $'cat << EOF > $OBJ/sshd_config\n\tPermitUserEnvironment yes'
-
-      # some tests want to use files under /bin as example files
-      for f in regress/sftp-cmds.sh regress/forwarding.sh; do
-        substituteInPlace $f --replace-fail '/bin' "$(dirname $(type -p ls))"
-      done
-
-      # set up NIX_REDIRECTS for direct invocations
-      set -a; source ~/.ssh/environment.base; set +a
-    ''
-    + lib.optionalString (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) ''
-      # The extra tests check PKCS#11 interactions, which softhsm emulates with software only
-      substituteInPlace regress/test-exec.sh \
-        --replace-fail /usr/local/lib/softhsm/libsofthsm2.so ${lib.getLib softhsm}/lib/softhsm/libsofthsm2.so
-    ''
-  );
-  # integration tests hard to get working on darwin with its shaky
-  # sandbox
-  # t-exec tests fail on musl
-  checkTarget =
-    lib.optionals (!stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isMusl) [
-      "t-exec"
-      "extra-tests"
-    ]
-    # other tests are less demanding of the environment
-    ++ [
-      "unit"
-      "file-tests"
-      "interop-tests"
-    ];
-
-  postInstall = ''
-    # Install ssh-copy-id, it's very useful.
-    cp contrib/ssh-copy-id $out/bin/
-    chmod +x $out/bin/ssh-copy-id
-    cp contrib/ssh-copy-id.1 $man/share/man/man1/
-  '';
-
-  installTargets = [ "install-nokeys" ];
-  installFlags = [
-    "sysconfdir=\${out}/etc/ssh"
-  ];
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    for binary in ssh sshd; do
-      $out/bin/$binary -V 2>&1 | grep -P "$(printf '^OpenSSH_\\Q%s\\E,' "$version")"
-    done
-  '';
-
-  passthru = {
-    inherit withKerberos;
-    tests =
-      let
-        withThisSsh =
-          test:
-          test.extendNixOS {
-            module = {
-              services.openssh.package = lib.mkForce finalAttrs.finalPackage;
-            };
-          };
-      in
-      {
-        borgbackup-integration = withThisSsh nixosTests.borgbackup;
-        nixosTest = withThisSsh nixosTests.openssh;
-        nixosTest-jemalloc = withThisSsh nixosTests.openssh-jemalloc;
-        nixosTest-mimalloc = withThisSsh nixosTests.openssh-mimalloc;
-        initrd-network-openssh = withThisSsh nixosTests.systemd-initrd-networkd-ssh;
-        openssh = finalAttrs.finalPackage.overrideAttrs (previousAttrs: {
-          pname = previousAttrs.pname + "-test";
-          doCheck = true;
-        });
-      };
-  };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Implementation of the SSH protocol${extraDesc}";
-    homepage = "https://www.openssh.com/";
-    changelog = "https://www.openssh.com/releasenotes.html";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    maintainers = extraMeta.maintainers or [ ];
-    teams = [ lib.teams.security-review ];
-    mainProgram = "ssh";
-    identifiers.cpeParts = {
-      vendor = "openbsd";
-      product = "openssh";
-      version = lib.head (lib.splitString "p" finalAttrs.version);
-      update = "p${lib.last (lib.splitString "p" finalAttrs.version)}";
-    };
-  }
-  // extraMeta;
-})
diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
deleted file mode 100644
index 1bb3b6733c17..000000000000
--- a/pkgs/tools/networking/openssh/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  callPackage,
-  lib,
-  fetchpatch,
-}:
-let
-  common = opts: callPackage (import ./common.nix opts) { };
-in
-{
-  openssh = common {
-    pname = "openssh";
-    version = "10.7p2";
-    hash = "sha256-FvkQB64LlzC6+qLV8uzwheA+gV0sQoPDJbS/uyDRJGA=";
-
-    extraMeta = {
-      maintainers = with lib.maintainers; [
-        das_j
-        helsinki-Jo
-        numinit
-        philiptaron
-      ];
-    };
-  };
-
-  openssh_hpn = common {
-    pname = "openssh-with-hpn";
-    version = "10.6p2";
-    hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
-    extraDesc = " with high performance networking patches";
-
-    extraPatches =
-      let
-        urlBase = "https://raw.githubusercontent.com/freebsd/freebsd-ports/b8d0a9401efe21977c43c0f60cf534042a070f56/security/openssh-portable/files";
-        noBlocklistdHpnGluePatch = "${urlBase}/extra-patch-no-blocklistd-hpn-glue";
-        hpnPatch = "${urlBase}/extra-patch-hpn";
-      in
-      [
-        # the blocklistd patch from FreeBSD ports is now required for HPN,
-        # unless we apply this HPN glue patch
-        (fetchpatch {
-          name = "ssh-no-blocklistd-hpn-glue.patch";
-          url = noBlocklistdHpnGluePatch;
-          extraPrefix = "";
-          hash = "sha256-QiPBQrcAQfFaFoTxY+mHoRO39+WTN1xTObEfE0i4mBM=";
-        })
-
-        # HPN Patch from FreeBSD ports
-        (fetchpatch {
-          name = "ssh-hpn-wo-channels.patch";
-          url = hpnPatch;
-          stripLen = 1;
-          excludes = [ "channels.c" ];
-          hash = "sha256-ZUDAELNCm71+/EzOwoGjvy6tt/HuIuum3DwfPL7ALsQ=";
-        })
-
-        (fetchpatch {
-          name = "ssh-hpn-channels.patch";
-          url = hpnPatch;
-          extraPrefix = "";
-          includes = [ "channels.c" ];
-          hash = "sha256-pDLUbjv5XIyByEbiRAXC3WMUPKmn15af1stVmcvr7fE=";
-        })
-      ];
-
-    extraConfigureFlags = [ "--with-hpn" ];
-    extraMeta = {
-      maintainers = with lib.maintainers; [ abbe ];
-    };
-  };
-
-  openssh_gssapi = common {
-    pname = "openssh-with-gssapi";
-    version = "10.6p2";
-    hash = "sha256-muRIcgkM8vBrPPn/FH5/FvMJZxNAdj7S+ZJIOYrinVs=";
-    extraDesc = " with GSSAPI support";
-
-    extraPatches = [
-      (fetchpatch {
-        name = "gssapi.patch";
-        url = "https://salsa.debian.org/ssh-team/openssh-gssapi/raw/debian/1%2510.6p1-1/debian/patches/gssapi.patch";
-        hash = "sha256-/gxGxXHyXo4xJXdoZiGSvKfej3Uws1vuzZUZXgZ2UwY=";
-      })
-    ];
-  };
-}
diff --git a/pkgs/tools/networking/openssh/dont_create_privsep_path.patch b/pkgs/tools/networking/openssh/dont_create_privsep_path.patch
deleted file mode 100644
index 23f3ab67a087..000000000000
--- a/pkgs/tools/networking/openssh/dont_create_privsep_path.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git i/Makefile.in w/Makefile.in
-index 04e1c8e5..9bd5d01b 100644
---- i/Makefile.in
-+++ w/Makefile.in
-@@ -329,7 +329,6 @@ install-files:
- 	$(MKDIR_P) $(DESTDIR)$(mandir)/$(mansubdir)5
- 	$(MKDIR_P) $(DESTDIR)$(mandir)/$(mansubdir)8
- 	$(MKDIR_P) $(DESTDIR)$(libexecdir)
--	$(MKDIR_P) -m 0755 $(DESTDIR)$(PRIVSEP_PATH)
- 	$(INSTALL) -m 0755 $(STRIP_OPT) ssh$(EXEEXT) $(DESTDIR)$(bindir)/ssh$(EXEEXT)
- 	$(INSTALL) -m 0755 $(STRIP_OPT) scp$(EXEEXT) $(DESTDIR)$(bindir)/scp$(EXEEXT)
- 	$(INSTALL) -m 0755 $(STRIP_OPT) ssh-add$(EXEEXT) $(DESTDIR)$(bindir)/ssh-add$(EXEEXT)
diff --git a/pkgs/tools/networking/openssh/locale_archive.patch b/pkgs/tools/networking/openssh/locale_archive.patch
deleted file mode 100644
index cfb27ffaa5b0..000000000000
--- a/pkgs/tools/networking/openssh/locale_archive.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git i/session.c w/session.c
-index e32c35c3..da3594ec 100644
---- i/session.c
-+++ w/session.c
-@@ -1057,6 +1057,10 @@ do_setup_env(struct ssh *ssh, Session *s, const char *shell)
- 		    auth_sock_name);
- 
- 
-+	/* NixOS path to the glibc locale archive, to be set in the systemd job */
-+	if (getenv("LOCALE_ARCHIVE"))
-+		child_set_env(&env, &envsize, "LOCALE_ARCHIVE", getenv("LOCALE_ARCHIVE"));
-+
- 	/* Set custom environment options from pubkey authentication. */
- 	if (options.permit_user_env) {
- 		for (n = 0 ; n < auth_opts->nenv; n++) {
diff --git a/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch b/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch
deleted file mode 100644
index cc7b0a8dc39e..000000000000
--- a/pkgs/tools/networking/openssh/seccomp-allow-map-noreserve.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-From a9dca063b0f17cf9b5d2816124ba03601f8bb0d6 Mon Sep 17 00:00:00 2001
-From: Cathal Mullan <contact@cathal.dev>
-Date: Thu, 3 Dec 2026 00:57:26 +0000
-Subject: [PATCH] seccomp sandbox: allow MAP_NORESERVE in mmap(2)
-
-Allocators such as Jemalloc and Scudo pass MAP_NORESERVE to mmap(2),
-which fails with EINVAL during preauth.
-
-Based on a prior patch by <ajordanr@google.com>:
-https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-December/041095.html
-
-Co-authored-by: Jordan R Abrahams-Whitehead <ajordanr@google.com>
---- a/sandbox-seccomp-filter.c
-+++ b/sandbox-seccomp-filter.c
-@@ -191,11 +191,14 @@
- #endif /* __NR_futex || __NR_futex_time64 */
- 
- #if defined(__NR_mmap) || defined(__NR_mmap2)
--# ifdef MAP_FIXED_NOREPLACE
--#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED|MAP_FIXED_NOREPLACE
--# else
--#  define SC_MMAP_FLAGS MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED
--# endif /* MAP_FIXED_NOREPLACE */
-+# ifndef MAP_FIXED_NOREPLACE
-+#  define MAP_FIXED_NOREPLACE 0
-+# endif
-+# ifndef MAP_NORESERVE
-+#  define MAP_NORESERVE 0
-+# endif
-+# define SC_MMAP_FLAGS (MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED| \
-+	MAP_FIXED_NOREPLACE|MAP_NORESERVE)
- /* Use this for both __NR_mmap and __NR_mmap2 variants */
- # define SC_MMAP(_nr) \
- 	SC_DENY_UNLESS_ARG_MASK(_nr, 3, SC_MMAP_FLAGS, EINVAL), \
diff --git a/pkgs/tools/networking/openssh/ssh-keysign-8.5.patch b/pkgs/tools/networking/openssh/ssh-keysign-8.5.patch
deleted file mode 100644
index 67c45b6b7d89..000000000000
--- a/pkgs/tools/networking/openssh/ssh-keysign-8.5.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/pathnames.h b/pathnames.h
-index cb44caa4..354fdf05 100644
---- a/pathnames.h
-+++ b/pathnames.h
-@@ -124,7 +124,7 @@
- 
- /* Location of ssh-keysign for hostbased authentication */
- #ifndef _PATH_SSH_KEY_SIGN
--#define _PATH_SSH_KEY_SIGN		"/usr/libexec/ssh-keysign"
-+#define _PATH_SSH_KEY_SIGN		"ssh-keysign"
- #endif
- 
- /* Location of ssh-pkcs11-helper to support keys in tokens */
---- a/sshconnect2.c
-+++ b/sshconnect2.c
-@@ -2021,7 +2021,7 @@
- 
- 		debug3_f("[child] pid=%ld, exec %s",
- 		    (long)getpid(), _PATH_SSH_KEY_SIGN);
--		execl(_PATH_SSH_KEY_SIGN, _PATH_SSH_KEY_SIGN, (char *)NULL);
-+		execlp(_PATH_SSH_KEY_SIGN, _PATH_SSH_KEY_SIGN, (char *)NULL);
- 		fatal_f("exec(%s): %s", _PATH_SSH_KEY_SIGN,
- 		    strerror(errno));
- 	}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 380ed625684e..7ef70b7b8f3d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2259,19 +2259,19 @@ with pkgs;
 
   openscadPackages = lib.recurseIntoAttrs (callPackage ../top-level/openscad-packages.nix { });
 
-  inherit (callPackage ../tools/networking/openssh { }) openssh openssh_hpn;
-
   opensshTest = openssh.tests.openssh;
 
   opensshWithKerberos = openssh.override {
     withKerberos = true;
   };
 
+  openssh_hpn = callPackage ../by-name/op/openssh/hpn.nix { };
+
   openssh_hpnWithKerberos = openssh_hpn.override {
     withKerberos = true;
   };
 
-  openssh_gssapi = (callPackage ../tools/networking/openssh { }).openssh_gssapi.override {
+  openssh_gssapi = callPackage ../by-name/op/openssh/gssapi.nix {
     withKerberos = true;
   };
 
