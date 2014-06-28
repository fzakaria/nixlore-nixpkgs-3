From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cabal builder: clean dist and other special files
Date: Sat, 28 Jun 2014 17:36:57 +0000
Message-ID: <3113.patch.dc0a6c3d1edd@nixpkgs.nixlore.dev>
In-Reply-To: <3113@nixpkgs.nixlore.dev>
References: <3113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3113/commits/dc0a6c3d1edd04f8ad1530765c15f3909db90478
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before, if we have a dist directory in a Haskell project that nix copies over to
the store, the cabal builder didn't properly rebuilt because all the
file modification dates were changed.

Now we filter the dist directory before we copy it to the store and also
run cabal clean prior to building. The clean is required in the case
were `src` isn't a path but a string, because filterSource refuses to
work in that case.

Fixes NixOS/nixpkgs#3112
---
 pkgs/build-support/cabal/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/build-support/cabal/default.nix b/pkgs/build-support/cabal/default.nix
index bc73d1f73a2b..0459a97b68fb 100644
--- a/pkgs/build-support/cabal/default.nix
+++ b/pkgs/build-support/cabal/default.nix
@@ -42,12 +42,24 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
           "isLibrary" "isExecutable" "testDepends"
         ];
 
+        # Directories and files that should be filtered out because they may interfere with the cabal build or are often
+        # very large and unnecessary.
+        directoriesToClean = [ ".cabal-sandbox" "dist" ];
+        filesToClean = [ "cabal.sandbox.config" ];
+
+        # Check if the given file should be filtered out.
+        shouldClean = path: type:
+          !( type == "directory" && builtins.elem (baseNameOf path) directoriesToClean
+          || type == "regular"   && builtins.elem (baseNameOf path) filesToClean
+          );
+
         # Stuff happening after the user preferences have been processed. We remove
         # internal attributes and strip null elements from the dependency lists, all
         # in the interest of keeping hashes stable.
         postprocess =
           x : (removeAttrs x internalAttrs) // {
                 buildInputs           = filter (y : ! (y == null)) x.buildInputs;
+                src                   = if builtins.typeOf x.src == "path" then builtins.filterSource shouldClean x.src else x.src;
                 propagatedBuildInputs = filter (y : ! (y == null)) x.propagatedBuildInputs;
                 propagatedUserEnvPkgs = filter (y : ! (y == null)) x.propagatedUserEnvPkgs;
                 doCheck               = enableCheckPhase && x.doCheck;
@@ -185,6 +197,11 @@ assert !enableStaticLibraries -> versionOlder "7.7" ghc.version;
                 test -f $i && ghc --make $i
               done
 
+              # This should not be needed for packages from hackage, but
+              # it's needed for local packages that have a `dist` directory. See
+              # https://github.com/NixOS/nixpkgs/issues/3112.
+              ./Setup clean
+
               for p in $extraBuildInputs $propagatedNativeBuildInputs; do
                 if [ -d "$p/lib/ghc-${ghc.ghc.version}/package.conf.d" ]; then
                   # Haskell packages don't need any extra configuration.
