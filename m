From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] testers.hasPkgConfigModules: allow versions to be specified per module
Date: Thu, 17 Dec 2026 11:55:36 +0000
Message-ID: <603652.patch.5a683b9b0947@nixpkgs.nixlore.dev>
In-Reply-To: <603652@nixpkgs.nixlore.dev>
References: <603652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603652/commits/5a683b9b09471126751e0c16a1931d7a0c564243
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/hasPkgConfigModules/tester.nix    | 35 +++++++++++++++----
 1 file changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
index b0b76f1e70d0..1b3a899da471 100644
--- a/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
+++ b/pkgs/build-support/testers/hasPkgConfigModules/tester.nix
@@ -8,19 +8,35 @@
 # Tester arguments
 {
   package,
-  moduleNames ? package.meta.pkgConfigModules,
+  moduleNames ? package.meta.pkgConfigModules or null,
+  moduleVersions ? null,
   testName ? "check-pkg-config-${package.pname or package.name}",
   version ? package.version or null,
   versionCheck ? false,
 }:
 
+# Versions in moduleVersions can override the default version
+# If we don't specify list of names of modules explicitly (either via package.meta.pkgConfigModules or as an argument
+# passed to this function), use the names of the attributes of moduleVersions.
+# If we do specify a list of names of modules explicitly, we cannot define additional modules in moduleVersions, but
+# we don't have to specify a new version for all of them.
+assert moduleVersions != null || moduleNames != null;
+assert
+  moduleVersions != null && moduleNames != null
+  -> lib.subtractLists moduleNames (lib.attrNames moduleVersions) == [ ];
+let
+  moduleNames' = if moduleNames != null then moduleNames else lib.attrNames moduleVersions;
+in
 runCommand testName
   {
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ package ];
-    inherit moduleNames version versionCheck;
+    inherit moduleVersions version versionCheck;
+    moduleNames = moduleNames';
+    strictDeps = true;
+    __structuredAttrs = true;
     meta = {
-      description = "Test whether ${package.name} exposes pkg-config modules ${lib.concatStringsSep ", " moduleNames}";
+      description = "Test whether ${package.name} exposes pkg-config modules ${lib.concatStringsSep ", " moduleNames'}";
     }
     # Make sure licensing info etc is preserved, as this is a concern for e.g. cache.nixos.org,
     # as hydra can't check this meta info in dependencies.
@@ -41,22 +57,27 @@ runCommand testName
     touch "$out"
     notFound=0
     versionMismatch=0
-    for moduleName in $moduleNames; do
+    for moduleName in "''${moduleNames[@]}"; do
       echo "checking pkg-config module $moduleName in $buildInputs"
       set +e
       moduleVersion="$($PKG_CONFIG --modversion $moduleName)"
       r=$?
       set -e
+      if [ -n "''${moduleVersions["$moduleName"]}" ]; then
+        expectedVersion="''${moduleVersions[$moduleName]}"
+      else
+        expectedVersion=$version
+      fi
       if [[ $r = 0 ]]; then
-        if [[ "$moduleVersion" == "$version" ]]; then
+        if [[ "$moduleVersion" == "$expectedVersion" ]]; then
           echo "✅ pkg-config module $moduleName exists and has version $moduleVersion"
         else
           echo "${
             if versionCheck then "❌" else "ℹ️"
-          } pkg-config module $moduleName exists at version $moduleVersion != $version (drv version)"
+          } pkg-config module $moduleName exists at version $moduleVersion != $expectedVersion (drv version)"
           ((versionMismatch+=1))
         fi
-        printf '%s\t%s\n' "$moduleName" "$version" >> "$out"
+        printf '%s\t%s\n' "$moduleName" "$expectedVersion" >> "$out"
       else
         echo "❌ pkg-config module $moduleName was not found"
         ((notFound+=1))
