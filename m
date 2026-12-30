From: "kurogeek" <kurogeek@lmvhaus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inventree: 1.7.6 -> 1.8.0
Date: Wed, 30 Dec 2026 11:10:14 +0000
Message-ID: <609392.patch.49bbccc04cfc@nixpkgs.nixlore.dev>
In-Reply-To: <609392@nixpkgs.nixlore.dev>
References: <609392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609392/commits/49bbccc04cfc879dd73907bbbd19b973a7cec4b9
X-GitHub-Login: kurogeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/inventree/InvenTree/blob/1.8.0/CHANGELOG.md

- Drop the django-allauth compatibility patch, it is part of 1.8.0.
- Set CI for the frontend build: the ora spinner of @lingui/cli 6 never
  terminates on the pty of the build log, which hangs `lingui extract`.
- Stop setting INVENTREE_PLUGIN_TESTING_SETUP in the checkPhase. Upstream
  CI does not set it, and it forces plugin URLs on, which fails the
  sample plugin tests.
---
 pkgs/by-name/in/inventree/package.nix | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
index 8aae928c55a8..2a21b563c0b4 100644
--- a/pkgs/by-name/in/inventree/package.nix
+++ b/pkgs/by-name/in/inventree/package.nix
@@ -1,6 +1,5 @@
 {
   fetchFromGitHub,
-  fetchpatch,
   fetchYarnDeps,
   lib,
   nodejs,
@@ -16,12 +15,12 @@
 }:
 let
 
-  version = "1.7.6";
+  version = "1.8.0";
   src = fetchFromGitHub {
     owner = "inventree";
     repo = "inventree";
     tag = "${version}";
-    hash = "sha256-yTnsX+3HHfwi979uuYQsNvzCw8DZPwFIfYgsUa/ADEo=";
+    hash = "sha256-NX8LIga0UTEyMkTKsBNyNSPFbGebKZ4wvJMyoffN6C4=";
     postCheckout = ''
       git -C $out rev-parse HEAD > $out/commit_hash.txt
       git -C $out show -s --format=%cd --date=short HEAD > $out/commit_date.txt
@@ -41,7 +40,7 @@ let
 
       yarnOfflineCache = fetchYarnDeps {
         yarnLock = finalAttrs.src + "/yarn.lock";
-        hash = "sha256-4jNo6YxHXJhSNhsgTMbYNhMgnHFc0n7Pd7bXvTVpvEY=";
+        hash = "sha256-iAB6jOLOofWrICea+ptjFgh7nSgvw/qdzVtRHdviU0E=";
       };
 
       nativeBuildInputs = [
@@ -51,6 +50,9 @@ let
         yarnInstallHook
       ];
 
+      # The ora spinner of @lingui/cli 6 never terminates on the pty of the nix build log
+      env.CI = true;
+
       buildPhase = ''
         runHook preBuild
 
@@ -78,20 +80,6 @@ python3Packages.buildPythonApplication rec {
   pyproject = true;
   inherit version src;
 
-  patches = [
-    # Compatibility with django-allauth >= 65.21
-    # https://github.com/inventree/InvenTree/pull/13236
-    (fetchpatch {
-      name = "bump-allauth.patch";
-      url = "https://github.com/inventree/InvenTree/commit/6387ae95e13913fda595276974687b6d90cb728a.patch";
-      includes = [
-        "src/backend/InvenTree/InvenTree/middleware.py"
-        "src/backend/InvenTree/users/*"
-      ];
-      hash = "sha256-Qfxp1vfA9xBD4Cb6/Viroi+zwBOoxQh9xr+mtylOwOk=";
-    })
-  ];
-
   # django-fsm-2 4.3.0 dropped the `transition` argument from `State.get_state()`
   # https://github.com/django-commons/django-fsm-2/pull/136
   postPatch = ''
@@ -321,7 +309,6 @@ python3Packages.buildPythonApplication rec {
 
     export INVENTREE_PLUGINS_ENABLED=true
     export INVENTREE_PLUGIN_TESTING=true
-    export INVENTREE_PLUGIN_TESTING_SETUP=true
 
     pushd src/backend/InvenTree &>/dev/null
     ${python3.interpreter} ./manage.py check
