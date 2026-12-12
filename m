From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] qtcreator: migrate to fetchGoModules
Date: Sat, 12 Dec 2026 15:20:06 +0000
Message-ID: <601400.patch.6bb0027cbe39@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6bb0027cbe39231a24db28e8707027e647bd01bb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/qt/qtcreator/package.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/qt/qtcreator/package.nix b/pkgs/by-name/qt/qtcreator/package.nix
index 45a4fd55fc87..3d12863a4d26 100644
--- a/pkgs/by-name/qt/qtcreator/package.nix
+++ b/pkgs/by-name/qt/qtcreator/package.nix
@@ -17,7 +17,7 @@
   elfutils,
   perf,
   callPackage,
-  buildGoModule,
+  fetchGoModules,
 }:
 let
   pname = "qtcreator";
@@ -26,16 +26,15 @@ let
     url = "mirror://qt/official_releases/${pname}/${lib.versions.majorMinor version}/${version}/qt-creator-opensource-src-${version}.tar.xz";
     hash = "sha256-XsO8zwbumhkFqHYKyfunoShWcvFAqX4MUsniSNkFGrg=";
   };
-  goModules =
-    (buildGoModule {
-      pname = "gocmdbridge";
-      version = "1.0.0";
-      inherit src;
-      vendorHash = "sha256-PUMQdVlf6evLjzs263SAecIA3aMuMbjIr1xEztiwmro=";
-      setSourceRoot = ''
-        sourceRoot=$(echo */src/libs/gocmdbridge/server)
-      '';
-    }).goModules;
+  goModules = fetchGoModules {
+    pname = "gocmdbridge";
+    version = "1.0.0";
+    inherit src;
+    hash = "sha256-PUMQdVlf6evLjzs263SAecIA3aMuMbjIr1xEztiwmro=";
+    setSourceRoot = ''
+      sourceRoot=$(echo */src/libs/gocmdbridge/server)
+    '';
+  };
 in
 stdenv'.mkDerivation {
   inherit pname version src;
