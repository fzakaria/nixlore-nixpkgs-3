From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libadwaita: enable strictDeps, structuredAttrs, modernize
Date: Mon, 14 Dec 2026 23:22:52 +0000
Message-ID: <602555.patch.4abc24a02818@nixpkgs.nixlore.dev>
In-Reply-To: <602555@nixpkgs.nixlore.dev>
References: <602555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602555/commits/4abc24a02818ef24b23436370cabc33f0688eafc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libadwaita/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libadwaita/package.nix b/pkgs/by-name/li/libadwaita/package.nix
index b6c6f5f3bfda..895bbd51deef 100644
--- a/pkgs/by-name/li/libadwaita/package.nix
+++ b/pkgs/by-name/li/libadwaita/package.nix
@@ -54,10 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
-    "-Ddocumentation=true"
-  ]
-  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
-    "-Dtests=false"
+    (lib.mesonBool "documentation" true)
+    (lib.mesonBool "tests" finalAttrs.finalPackage.doCheck)
   ];
 
   buildInputs = [
@@ -77,6 +75,8 @@ stdenv.mkDerivation (finalAttrs: {
     xvfb-run
   ];
 
+  strictDeps = true;
+
   # Tests had to be disabled on Darwin because test-button-content fails
   #
   # not ok /Adwaita/ButtonContent/style_class_button - Gdk-FATAL-CRITICAL:
@@ -126,6 +126,8 @@ stdenv.mkDerivation (finalAttrs: {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     changelog = "https://gitlab.gnome.org/GNOME/libadwaita/-/blob/${finalAttrs.version}/NEWS";
     description = "Library to help with developing UI for mobile devices using GTK/GNOME";
