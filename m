From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fcron: modernizing
Date: Sun, 13 Dec 2026 11:35:13 +0000
Message-ID: <601807.patch.f9ea9d75a776@nixpkgs.nixlore.dev>
In-Reply-To: <601807@nixpkgs.nixlore.dev>
References: <601807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601807/commits/f9ea9d75a7760308e851cf41758a46b6babd09c5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 +
 pkgs/by-name/fc/fcron/package.nix    | 80 ++++++++++++++++++++++------
 2 files changed, 67 insertions(+), 15 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d2d55e4dff0a..2278c3b4c7ac 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -92,6 +92,8 @@
 
 - GHC no longer uses the deprecated gold linker on certain GNU platforms. It now always uses the platform's default linker.
 
+- `fcron` will now by builded by default from the sources on [githug](https://github.com/yo8192/fcron) to enhance configurability and oversight of the package build process.
+
 - `opsdroid`'s optional dependencies for connectors, databases and parsers have been moved to `optional-dependencies`
 
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
diff --git a/pkgs/by-name/fc/fcron/package.nix b/pkgs/by-name/fc/fcron/package.nix
index 6e5919366711..897fd455fc90 100644
--- a/pkgs/by-name/fc/fcron/package.nix
+++ b/pkgs/by-name/fc/fcron/package.nix
@@ -4,31 +4,48 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch2,
   autoreconfHook,
   perl,
   buildPackages,
   busybox,
   vim,
+  docbook2x,
+  docbook_sgml_dtd_41,
+  dsssl,
+  lynx,
+  openjade,
+  python3,
   sendmailProgram ?
-    if lib.meta.availableOn stdenv.hostPlatform busybox then "${busybox}/sbin/sendmail" else null,
-  editorProgram ? if lib.meta.availableOn stdenv.hostPlatform vim then "${vim}/bin/vi" else null,
+    lib.optional lib.meta.availableOn stdenv.hostPlatform busybox
+      "${busybox}/sbin/sendmail",
+  editorProgram ? lib.optional lib.meta.availableOn stdenv.hostPlatform vim "${vim}/bin/vi",
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcron";
-  version = "3.4.1";
+  version = "3_4_1";
 
-  src = fetchurl {
-    url = "http://fcron.free.fr/archives/fcron-${finalAttrs.version}.src.tar.gz";
-    sha256 = "sha256-dXF+ORbLzvvN5Y57/VFRUNdfdjI4Wy22vdL7wkKJ7NU=";
+  src = fetchFromGitHub {
+    owner = "yo8192";
+    repo = "fcron";
+    tag = "ver${finalAttrs.version}";
+    sha256 = "sha256-OvYD9Cb1Kzt/rBZpO0Ahu7nmtRJHPH2gfYZSXZ6EFMY=";
   };
 
   # fcron-test-for-fdatasync.patch below modifies configure.in and config.h.in,
   # so configure needs to be rebuilt.
-  nativeBuildInputs = [ autoreconfHook ];
+  nativeBuildInputs = [
+    autoreconfHook
+    docbook2x
+    dsssl
+    lynx
+    openjade
+    python3
+  ];
 
   buildInputs = [ perl ];
 
@@ -48,19 +65,38 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-sendmail=${if sendmailProgram == null then "no" else sendmailProgram}"
-    "--with-editor=${if editorProgram == null then "no" else editorProgram}"
+    "--with-sendmail=${if sendmailProgram != [ ] then sendmailProgram else "no"}"
+    "--with-editor=${if editorProgram != [ ] then editorProgram else "no"}"
     "--with-bootinstall=no"
     "--localstatedir=/var"
     "--sysconfdir=/etc"
     "--with-rootname=root"
     "--with-rootgroup=root"
-    "--disable-checks"
+    #"--disable-checks"
+    "--with-db2man=${docbook2x}/bin/docbook2man"
+    "--with-dsssl-dir=${dsssl}/share/sgml/docbook/dsssl-stylesheets"
   ]
   ++ lib.optionals (!(stdenv.buildPlatform.canExecute stdenv.hostPlatform)) [
     "ac_cv_func_memcmp_working=yes"
   ];
 
+  # The GitHub source does not include prebuilt documentation.
+  postPatch = ''
+    substituteInPlace doc/Makefile.in \
+      --replace-fail 'install-staged: doc-if-none clean' 'install-staged: doc-if-none' \
+      --replace-fail '> /dev/null 2>&1 ;' ';'
+  '';
+
+  env.SGML_CATALOG_FILES = lib.concatStringsSep ":" [
+    "${openjade}/share/sgml/openjade/catalog"
+    "${docbook_sgml_dtd_41}/sgml/dtd/docbook-4.1/docbook.cat"
+  ];
+
+  # docbook2x's docbook2man expects SGML input.
+  preBuild = ''
+    makeFlagsArray+=("DB2MAN_BEFORE=docbook2man --sgml" "DB2MAN_AFTER=")
+  '';
+
   installTargets = [ "install-staged" ]; # install does also try to change permissions of /etc/* files
 
   # fcron tries to install pid into system directory on install
@@ -75,23 +111,37 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preConfigure = ''
-    sed -i 's@/usr/bin/env perl@${lib.getExe buildPackages.perl}@g' configure script/*
+    substituteInPlace configure script/* \
+      --replace-fail '/usr/bin/env perl' '${lib.getExe buildPackages.perl}'
+
     # Don't let fcron create the group fcron, nix(os) should do this
-    sed -i '2s@.*@exit 0@' script/user-group
+    substituteInPlace script/user-group \
+      --replace-fail '# Check if the user and group given in arguments' 'exit 0'
 
     # --with-bootinstall=no shoud do this, didn't work. So just exit the script before doing anything
-    sed -i '2s@.*@exit 0@' script/boot-install
+    substituteInPlace script/boot-install \
+      --replace-fail '# Install fcron under SysV system.' 'exit 0'
 
     # also don't use chown or chgrp for documentation (or whatever) when installing
     find -type f | xargs sed -i -e 's@^\(\s\)*chown@\1:@' -e 's@^\(\s\)*chgrp@\1:@'
   '';
 
-  passthru.tests.nixos = nixosTests.fcron;
+  passthru = {
+    tests.nixos = nixosTests.fcron;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "ver(.*)"
+      ];
+    };
+  };
 
   meta = {
     description = "Command scheduler with extended capabilities over cron and anacron";
     homepage = "http://fcron.free.fr";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ guelakais ];
+    mainProgram = "fcron";
   };
 })
