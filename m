From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildPythonPackage: add installFlags
Date: Tue, 16 Feb 2016 14:54:18 +0000
Message-ID: <13035.patch.9fcee9d767ec@nixpkgs.nixlore.dev>
In-Reply-To: <13035@nixpkgs.nixlore.dev>
References: <13035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13035/commits/9fcee9d767ecbab7fd9c751a1754843da178a15c
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/generic/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index dab20b2f7447..7004962fca4f 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -41,6 +41,9 @@
 # generated binaries.
 , makeWrapperArgs ? []
 
+# Additional flags to pass to "pip install".
+, installFlags ? []
+
 , ... } @ attrs:
 
 
@@ -86,6 +89,8 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
     runHook postBuild
   '';
 
+  # FIXME: cleanup `installFlags` expansion to just ` ${toString installFlags}` --
+  # it's done this way now to avoid a mass rebuild.
   installPhase = attrs.installPhase or ''
     runHook preInstall
 
@@ -93,7 +98,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
 
     pushd dist
-    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache
+    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache${if installFlags == [] then "" else " ${toString installFlags}"}
     popd
 
     runHook postInstall
