From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/15] pkgs/python/mk-python-derivation: choose format in a single condition
Date: Tue, 24 Nov 2026 19:50:36 +0000
Message-ID: <592689.patch.83988e98fdbe@nixpkgs.nixlore.dev>
In-Reply-To: <592689@nixpkgs.nixlore.dev>
References: <592689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592689/commits/83988e98fdbe42df3f0b089d2faddcc1ac9e3adb
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix            | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index b5f7cb7f21e8..c457e0e8c3c5 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -379,14 +379,18 @@ lib.extendMkDerivation {
         ) relaxDepsHooks
         ++ optionals removeBinBytecode removeBytecodeHooks
         ++ optionals (attrs ? src.name && hasZipSuffix attrs.src.name) zipInputs
-        ++ optionals (format' == "setuptools") setupToolsFormatHooks
-        ++ optionals (format' == "pyproject") (
-          if isBootstrapPackage then bootstrappedPyprojectFormatHooks else pyprojectFormatHooks
+        ++ (
+          if format' == "setuptools" then
+            setupToolsFormatHooks
+          else if format' == "pyproject" then
+            (if isBootstrapPackage then bootstrappedPyprojectFormatHooks else pyprojectFormatHooks)
+          else if format' == "wheel" then
+            (if isBootstrapPackage then bootstrappedWheelFormatHooks else wheelFormatHooks)
+          else if format' == "egg" then
+            eggFormatHooks
+          else
+            [ ]
         )
-        ++ optionals (format' == "wheel") (
-          if isBootstrapPackage then bootstrappedWheelFormatHooks else wheelFormatHooks
-        )
-        ++ optionals (format' == "egg") eggFormatHooks
         ++ optionals (format' != "other") (
           if isBootstrapInstallPackage then bootstrappedPypaFormatHooks else pypaFormatHooks
         )
