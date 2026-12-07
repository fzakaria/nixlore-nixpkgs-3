From: "locnide" <locnide@alpaga.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Mon, 07 Dec 2026 23:34:49 +0000
Message-ID: <599003.patch.536b06981fb9@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003/commits/536b06981fb9e16badddf718b85d2963c1c20392
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/panel-material-ui/default.nix           | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/panel-material-ui/default.nix b/pkgs/development/python-modules/panel-material-ui/default.nix
index 66d12d8a850e..3227ffd48b14 100644
--- a/pkgs/development/python-modules/panel-material-ui/default.nix
+++ b/pkgs/development/python-modules/panel-material-ui/default.nix
@@ -15,13 +15,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "panel-material-ui";
-  version = "0.16.7";
+  version = "0.17.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "panel_material_ui";
     inherit (finalAttrs) version;
-    hash = "sha256-LrP7If6+EXP3K9fbU32IiikUBvpZ558zUZNy7EFdqZU=";
+    hash = "sha256-jec1Zs472mB3hw3Dk1VzQeF39VpFaTTTXL1rI6kfZ2w=";
   };
 
   # The sdist already ships the compiled JS bundle; compiling it would
@@ -30,8 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     # panel is only needed at build time to compile the JS bundle
-    substituteInPlace pyproject.toml \
-      --replace-fail '"panel >=1.9.0", ' ""
+    sed -i -E "s/['\"]panel[[:space:]]?>=([0-9]\.?)+['\"],?//g" pyproject.toml
   '';
 
   build-system = [
