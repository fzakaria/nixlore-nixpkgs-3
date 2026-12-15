From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sysstat: enable strictDeps, structuredAttrs, modernize
Date: Tue, 15 Dec 2026 13:54:37 +0000
Message-ID: <602782.patch.9eff309c44d7@nixpkgs.nixlore.dev>
In-Reply-To: <602782@nixpkgs.nixlore.dev>
References: <602782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602782/commits/9eff309c44d7e077b2715a84f7a0860e7dec753f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sysstat/package.nix | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sy/sysstat/package.nix b/pkgs/by-name/sy/sysstat/package.nix
index dbee32b78ef2..dcdbb3fcbc9d 100644
--- a/pkgs/by-name/sy/sysstat/package.nix
+++ b/pkgs/by-name/sy/sysstat/package.nix
@@ -2,7 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  coreutils,
   gettext,
+  bashNonInteractive,
   bzip2,
 }:
 
@@ -10,6 +12,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "sysstat";
   version = "12.8.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "sysstat";
     repo = "sysstat";
@@ -17,15 +22,21 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-5OTsYpN3uKqdr45cDkabPzt/3RnGCMElKodff3sgFEQ=";
   };
 
-  buildInputs = [ gettext ];
+  nativeBuildInputs = [
+    gettext
+  ];
 
-  preConfigure = ''
-    export PATH_CP=$(type -tp cp)
-    export PATH_CHKCONFIG=/no-such-program
-    export BZIP=${bzip2.bin}/bin/bzip2
-    export SYSTEMCTL=systemctl
-    export COMPRESS_MANPG=n
-  '';
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  env = {
+    PATH_CP = "${coreutils}/bin/cp";
+    PATH_CHKCONFIG = "/no-such-program";
+    BZIP = "${bzip2.bin}/bin/bzip2";
+    SYSTEMCTL = "systemctl";
+    COMPRESS_MANPG = "n";
+  };
 
   makeFlags = [
     "SYSCONFIG_DIR=$(out)/etc"
