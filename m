From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] gob2: modernize
Date: Mon, 21 Dec 2026 08:33:04 +0000
Message-ID: <605385.patch.b0a16aab0802@nixpkgs.nixlore.dev>
In-Reply-To: <605385@nixpkgs.nixlore.dev>
References: <605385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605385/commits/b0a16aab08024192a701ea045c0935f5b92dbfc8
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/go/gob2/package.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/go/gob2/package.nix b/pkgs/by-name/go/gob2/package.nix
index 87b1627cbdec..c557360941fa 100644
--- a/pkgs/by-name/go/gob2/package.nix
+++ b/pkgs/by-name/go/gob2/package.nix
@@ -9,26 +9,31 @@
   gnome,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gob2";
   version = "2.0.20";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "mirror://gnome/sources/gob2/${lib.versions.majorMinor version}/gob2-${version}.tar.xz";
-    sha256 = "5fe5d7990fd65b0d4b617ba894408ebaa6df453f2781c15a1cfdf2956c0c5428";
+    url = "mirror://gnome/sources/gob2/${lib.versions.majorMinor finalAttrs.version}/gob2-${finalAttrs.version}.tar.xz";
+    hash = "sha256-X+XXmQ/WWw1LYXuolECOuqbfRT8ngcFaHP3ylWwMVCg=";
   };
 
   # configure script looks for d-bus but it is only needed for tests
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    glib
+  nativeBuildInputs = [
+    pkg-config
     bison
     flex
   ];
+  buildInputs = [
+    glib
+  ];
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
+      packageName = finalAttrs.pname;
       versionPolicy = "none";
     };
   };
@@ -40,4 +45,4 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
   };
-}
+})
