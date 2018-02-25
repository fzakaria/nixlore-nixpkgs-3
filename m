From: "Brian Olsen" <brian@maven-group.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dovecot_pigeonhole: patch and builder for precompiled sieve scripts
Date: Sun, 25 Feb 2018 11:28:16 +0000
Message-ID: <35536.patch.d63fe23be038@nixpkgs.nixlore.dev>
In-Reply-To: <35536@nixpkgs.nixlore.dev>
References: <35536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35536/commits/d63fe23be038a6ad2cf9fa82213122467a999621
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pigeonhole/0001-binary-mtime.patch        | 39 +++++++++++++++++++
 .../dovecot/plugins/pigeonhole/compile.nix    | 38 ++++++++++++++++++
 .../dovecot/plugins/pigeonhole/default.nix    |  7 +++-
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 84 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/mail/dovecot/plugins/pigeonhole/0001-binary-mtime.patch
 create mode 100644 pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix

diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/0001-binary-mtime.patch b/pkgs/servers/mail/dovecot/plugins/pigeonhole/0001-binary-mtime.patch
new file mode 100644
index 000000000000..39a37dab8407
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/0001-binary-mtime.patch
@@ -0,0 +1,39 @@
+From 31287bdc3487c3a710a27a3c1721bf88bfa23210 Mon Sep 17 00:00:00 2001
+From: Brian Olsen <brian@maven-group.org>
+Date: Sun, 4 Feb 2018 04:36:03 +0100
+Subject: [PATCH] When binary and script have same mtime count as up-to-date
+
+---
+ src/lib-sieve/storage/file/sieve-file-script.c | 2 +-
+ src/lib-sieve/storage/ldap/sieve-ldap-script.c | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/lib-sieve/storage/file/sieve-file-script.c b/src/lib-sieve/storage/file/sieve-file-script.c
+index 3c4ec606..27d1bd04 100644
+--- a/src/lib-sieve/storage/file/sieve-file-script.c
++++ b/src/lib-sieve/storage/file/sieve-file-script.c
+@@ -493,7 +493,7 @@ static int sieve_file_script_binary_read_metadata
+ 
+ 	if ( bstat->st_mtime < sstat->st_mtime ||
+ 		(bstat->st_mtime == sstat->st_mtime &&
+-			ST_MTIME_NSEC(*bstat) <= ST_MTIME_NSEC(*sstat)) ) {
++			ST_MTIME_NSEC(*bstat) < ST_MTIME_NSEC(*sstat)) ) {
+ 		if ( svinst->debug ) {
+ 			e_debug(script->event,
+ 				"Sieve binary `%s' is not newer "
+diff --git a/src/lib-sieve/storage/ldap/sieve-ldap-script.c b/src/lib-sieve/storage/ldap/sieve-ldap-script.c
+index 1c732db0..4a1f74ff 100644
+--- a/src/lib-sieve/storage/ldap/sieve-ldap-script.c
++++ b/src/lib-sieve/storage/ldap/sieve-ldap-script.c
+@@ -132,7 +132,7 @@ static int sieve_ldap_script_binary_read_metadata
+ 	string_t *dn, *modattr;
+ 
+ 	/* config file changed? */
+-	if ( bmtime <= lstorage->set_mtime ) {
++	if ( bmtime < lstorage->set_mtime ) {
+ 		if ( svinst->debug ) {
+ 			e_debug(script->event,
+ 				"Sieve binary `%s' is not newer "
+-- 
+2.39.3 (Apple Git-145)
+
diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
new file mode 100644
index 000000000000..8b4d321c159d
--- /dev/null
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/compile.nix
@@ -0,0 +1,38 @@
+{dovecot_pigeonhole, lib, writeText }:
+{ name, plugins ? [], extensions ? [], globalExtensions ? [], meta ? {}, nativeBuildInputs ? [], ... } @ args:
+with lib;
+let
+  config = writeText "buildSieveScripts-${name}-config" ''
+    plugin {
+      ${optionalString (plugins != [])
+        "sieve_plugins = ${concatStringsSep " " (map (e: "sieve_${e}") plugins)}"}
+      ${optionalString (extensions != [])
+        "sieve_extensions = ${concatStringsSep " " extensions}"}
+      ${optionalString (globalExtensions != [])
+        "sieve_global_extensions = ${concatStringsSep " " globalExtensions}"}
+    }
+  '';
+in
+
+dovecot_pigeonhole.stdenv.mkDerivation (args // {
+  inherit name;
+  nativeBuildInputs = nativeBuildInputs ++ [ dovecot_pigeonhole ];
+  installPhase = ''
+    mkdir -p "$out/sieve/"
+    for k in $(find * -name \*.sieve); do
+      mkdir -p "$out/sieve/$(dirname "$k")"
+      cp -a "$k" "$out/sieve/$k"
+      if [[ ! -L "$k" ]]; then
+        echo "Compiling $k"
+        touch -m --date=@0 "$out/sieve/$k"
+      else
+        echo "Compiling $k -> $(readlink -f "$k")"
+      fi
+      sievec -c "${config}" "$out/sieve/$k"
+    done
+  '' + (args.installPhase or "");
+
+  meta = {
+    platforms = dovecot_pigeonhole.meta.platforms or lib.platforms.all;
+  } // meta;
+})
diff --git a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
index a8cfeb9eb749..2bd3fd27dc84 100644
--- a/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
+++ b/pkgs/servers/mail/dovecot/plugins/pigeonhole/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, dovecot, openssl }:
+{ lib, stdenv, fetchpatch, fetchurl, dovecot, openssl }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
 in stdenv.mkDerivation rec {
@@ -12,6 +12,11 @@ in stdenv.mkDerivation rec {
 
   buildInputs = [ dovecot openssl ];
 
+  patches = [
+    # Fix mtime comparison so that scripts can be precompiled
+    ./0001-binary-mtime.patch
+  ];
+
   preConfigure = ''
     substituteInPlace src/managesieve/managesieve-settings.c --replace \
       ".executable = \"managesieve\"" \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fcff0c1abea0..b2d42a003bb9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26343,6 +26343,7 @@ with pkgs;
   dovecot = callPackage ../servers/mail/dovecot { };
   dovecot_pigeonhole = callPackage ../servers/mail/dovecot/plugins/pigeonhole { };
   dovecot_fts_xapian = callPackage ../servers/mail/dovecot/plugins/fts_xapian { };
+  buildSieveScripts = callPackage ../servers/mail/dovecot/plugins/pigeonhole/compile.nix { };
 
   dspam = callPackage ../servers/mail/dspam { };
 
