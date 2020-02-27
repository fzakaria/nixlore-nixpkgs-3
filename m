From: "Xavier Zwirtz" <me@xavierzwirtz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildPythonApplication: added withPackages withPackages is added to the derivation created by buildPythonApplication, providing a way to inject python packages into an already created derivation.
Date: Thu, 27 Feb 2020 03:22:51 +0000
Message-ID: <81157.patch.e0e39150ba13@nixpkgs.nixlore.dev>
In-Reply-To: <81157@nixpkgs.nixlore.dev>
References: <81157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81157/commits/e0e39150ba1332e28d488e8401e9cb448296cb0a
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/mk-python-derivation.nix           | 33 ++++++++++++++++++-
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 020298cc8e9f..d88803d2ca22 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -23,6 +23,10 @@
 , eggUnpackHook
 , eggBuildHook
 , eggInstallHook
+, includeWithPackages ? false
+, runCommand
+, xorg
+, makeWrapper
 }:
 
 { name ? "${attrs.pname}-${attrs.version}"
@@ -171,4 +175,31 @@ let
 passthru.updateScript = let
     filename = builtins.head (lib.splitString ":" self.meta.position);
   in attrs.passthru.updateScript or [ update-python-libraries filename ];
-in lib.extendDerivation true passthru self
+in
+let selfExtended = 
+  if includeWithPackages == false then self 
+  else self // {
+    withPackages = toWrap : packages : 
+      runCommand "${self.name}+${
+        lib.strings.concatStringsSep "+"
+            (builtins.map (package: package.name) packages)
+      }" { 
+        buildInputs = [ xorg.lndir makeWrapper ]; 
+      } ''
+      mkdir $out
+      lndir ${self} $out
+      for command in ${lib.strings.concatStringsSep " " toWrap}; do
+          wrapProgram "$command" --prefix PYTHONPATH : \
+            ${
+              lib.strings.concatStringsSep ":"
+                (
+                  builtins.map (package: "${package}/${python.sitePackages}")
+                    packages
+                )
+            }
+      done
+      '';
+  };
+in
+
+lib.extendDerivation true passthru selfExtended
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 409fff8994c8..889046c77490 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -50,6 +50,7 @@ let
   buildPythonApplication = makeOverridablePythonPackage ( makeOverridable (callPackage ../development/interpreters/python/mk-python-derivation.nix {
     namePrefix = "";        # Python applications should not have any prefix
     toPythonModule = x: x;  # Application does not provide modules.
+    includeWithPackages = true;
   }));
 
   # See build-setupcfg/default.nix for documentation.
