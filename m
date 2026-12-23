From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] faugus-launcher: 2.6.6 -> 2.7.0
Date: Wed, 23 Dec 2026 00:19:45 +0000
Message-ID: <606219.patch.cc227999674e@nixpkgs.nixlore.dev>
In-Reply-To: <606219@nixpkgs.nixlore.dev>
References: <606219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606219/commits/cc227999674eba146601a0523da4e8ed7d684284
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.6.6...2.7.0

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.7.0
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 0c21326bb7d5..e5c27aed8801 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  aurelia,
   coreutils,
   gamemode,
   gawk,
@@ -10,6 +11,7 @@
   gogdl,
   gst_all_1,
   icoextract,
+  lazypeon,
   legendary-gl,
   libadwaita,
   libgudev,
@@ -30,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.6.6";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-nOlDv4WB3d+ZQPojCzRbCOijxFWH8ZBi2C46HzMxLN8=";
+    hash = "sha256-M0fmHeVCeQsIHjaaeH2PXPV7r2PR0cSljUxrxoH2/CQ=";
   };
 
   postPatch = ''
@@ -45,8 +47,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     substituteInPlace faugus/path_manager.py \
       --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
+      --replace-fail "PathManager.user_data('faugus-launcher/aurelia')" "'${lib.getExe aurelia}'" \
       --replace-fail "PathManager.user_data('faugus-launcher/legendary')" "'${lib.getExe legendary-gl}'" \
-      --replace-fail "PathManager.user_data('faugus-launcher/gogdl')" "'${lib.getExe gogdl}'"
+      --replace-fail "PathManager.user_data('faugus-launcher/gogdl')" "'${lib.getExe gogdl}'" \
+      --replace-fail "PathManager.user_data('faugus-launcher/lazypeon')" "'${lib.getExe lazypeon}'" \
+      --replace-fail "PathManager.user_data('faugus-launcher/openbnet-gamelogin.exe')" "'${lazypeon}/libexec/openbnet/openbnet-gamelogin.exe'"
   ''
   + lib.optionalString lsfgSupport ''
     substituteInPlace faugus/path_manager.py \
@@ -94,6 +99,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     pillow
     psutil
     pygobject3
+    qrcode
     requests
     vdf
   ];
