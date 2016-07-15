From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wrapFonts: remove
Date: Fri, 15 Jul 2016 22:02:33 +0000
Message-ID: <16994.patch.d8122d057fad@nixpkgs.nixlore.dev>
In-Reply-To: <16994@nixpkgs.nixlore.dev>
References: <16994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16994/commits/d8122d057fad8452c8a164c5241801f7bc380b41
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed since this attribute is no longer used and depends on
`builderDefs`.
---
 pkgs/data/fonts/fontWrap/default.nix | 31 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/data/fonts/fontWrap/default.nix

diff --git a/pkgs/data/fonts/fontWrap/default.nix b/pkgs/data/fonts/fontWrap/default.nix
deleted file mode 100644
index e2822cf164f0..000000000000
--- a/pkgs/data/fonts/fontWrap/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-args @ { fetchurl, stdenv, builderDefs, paths, mkfontdir, mkfontscale }:
-with args;
-  let localDefs = builderDefs.passthru.function {
-    src =""; /* put a fetchurl here */
-    buildInputs = [mkfontdir mkfontscale];
-    configureFlags = [];
-  };
-  in with localDefs;
-let
-  doInstall = fullDepEntry ("
-    mkdir -p \$out/share/fonts/
-    cd \$out/share/fonts
-    for i in ${toString paths}; do
-      find \$i -type f -exec ln -s '{}' . ';' ;
-    done
-    mkfontdir 
-    mkfontscale
-  ") [minInit addInputs defEnsureDir] ;
-in
-stdenv.mkDerivation rec {
-  name = "wrapped-font-dir";
-  builder = writeScript (name + "-builder")
-    (textClosure localDefs [ doInstall doForceShare doPropagate]);
-  preferLocalBuild = true;
-  meta = {
-    description = "
-    Just a wrapper to create fonts.dir and fonts.scale .
-";
-    inherit src;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 791b9031efae..b9ce7a696cfc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11739,8 +11739,6 @@ in
 
   culmus = callPackage ../data/fonts/culmus { };
 
-  wrapFonts = paths : (callPackage ../data/fonts/fontWrap { inherit paths; });
-
   clearlyU = callPackage ../data/fonts/clearlyU { };
 
   cm_unicode = callPackage ../data/fonts/cm-unicode {};
