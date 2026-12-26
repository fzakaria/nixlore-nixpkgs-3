From: "kinnrai" <me@kinnrai.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pandoc-drawio-filter: 1.1 -> 1.2
Date: Sat, 26 Dec 2026 12:19:18 +0000
Message-ID: <607618.patch.47123235c793@nixpkgs.nixlore.dev>
In-Reply-To: <607618@nixpkgs.nixlore.dev>
References: <607618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607618/commits/47123235c793ee9bda936f01354de385364e173b
X-GitHub-Login: kinnrai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now declares the correct version in pyproject.toml. Use the setuptools backend and run the new pytest suite.

Diff: https://github.com/tfc/pandoc-drawio-filter/compare/1.1...1.2
---
 .../pa/pandoc-drawio-filter/package.nix       | 80 ++++++++++---------
 1 file changed, 42 insertions(+), 38 deletions(-)

diff --git a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
index dad4b5e784be..588365af184d 100644
--- a/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
+++ b/pkgs/by-name/pa/pandoc-drawio-filter/package.nix
@@ -1,58 +1,62 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
+  drawio,
   drawio-headless,
   pandoc,
   runCommand,
   texliveTeTeX,
 }:
 
-let
-  version = "1.1";
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "pandoc-drawio-filter";
+  version = "1.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tfc";
     repo = "pandoc-drawio-filter";
-    rev = version;
-    sha256 = "sha256-2XJSAfxqEmmamWIAM3vZqi0mZjUUugmR3zWw8Imjadk=";
+    tag = finalAttrs.version;
+    hash = "sha256-Xe+WhlMu8p+pa/c+oe3yuvqKYx6FTjxHlAhE4GRacF0=";
   };
 
-  pandoc-drawio-filter = python3Packages.buildPythonApplication {
-    format = "setuptools";
-    pname = "pandoc-drawio-filter";
-
-    inherit src version;
-
-    propagatedBuildInputs = [
-      drawio-headless
-      python3Packages.pandocfilters
-    ];
-
-    passthru.tests.example-doc =
-      let
-        env = {
-          nativeBuildInputs = [
-            pandoc
-            pandoc-drawio-filter
-            texliveTeTeX
-          ];
-        };
-      in
-      runCommand "$pandoc-drawio-filter-example-doc.pdf" env ''
-        cp -r ${src}/example/* .
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = [ python3Packages.pandocfilters ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      (if stdenv.hostPlatform.isLinux then drawio-headless else drawio)
+    ])
+  ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
+  passthru.tests.example-doc =
+    runCommand "${finalAttrs.pname}-example-doc.pdf"
+      {
+        nativeBuildInputs = [
+          pandoc
+          finalAttrs.finalPackage
+          texliveTeTeX
+        ];
+      }
+      ''
+        cp -r ${finalAttrs.src}/example/* .
         pandoc -F pandoc-drawio example.md -T pdf -o $out
       '';
 
-    meta = {
-      homepage = "https://github.com/tfc/pandoc-drawio-filter";
-      description = "Pandoc filter which converts draw.io diagrams to PDF";
-      license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ tfc ];
-      mainProgram = "pandoc-drawio";
-    };
+  meta = {
+    homepage = "https://github.com/tfc/pandoc-drawio-filter";
+    description = "Pandoc filter which converts draw.io diagrams to PDF";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tfc ];
+    mainProgram = "pandoc-drawio";
+    inherit (drawio.meta) platforms;
   };
-
-in
-
-pandoc-drawio-filter
+})
