From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: init at 1.6.0
Date: Wed, 13 Nov 2019 12:39:44 +0000
Message-ID: <73087.rc345735991@nixpkgs.nixlore.dev>
In-Reply-To: <73087.patch.a4e600e9d3d9@nixpkgs.nixlore.dev>
References: <73087@nixpkgs.nixlore.dev> <73087.patch.a4e600e9d3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73087#discussion_r345735991
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10424,6 +10424,10 @@ in
>  
>    texi2mdoc = callPackage ../tools/misc/texi2mdoc { };
>  
> +  texlab = callPackage ../development/tools/misc/texlab {
> +    texlab-citeproc-build-deps = nodePackages."texlab-citeproc-build-deps-../tools/misc/texlab/citeproc";

please add the following to add support for darwin:
```diff
diff --git i/pkgs/development/tools/misc/texlab/default.nix w/pkgs/development/tools/misc/texlab/default.nix
index c97131a4794..19ce67de803 100644
--- i/pkgs/development/tools/misc/texlab/default.nix
+++ w/pkgs/development/tools/misc/texlab/default.nix
@@ -1,7 +1,8 @@
-{ lib
+{ stdenv
 , rustPlatform
 , fetchFromGitHub
 , nodejs
+, Security
 , texlab-citeproc-build-deps
 }:
 
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [ nodejs ];
 
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
+
   patchPhase = ''
     rm build.rs
     ln -s ${texlab-citeproc-build-deps}/lib/node_modules/citeproc/node_modules src/citeproc/js
@@ -27,7 +30,7 @@ rustPlatform.buildRustPackage rec {
 
   preBuild = "(cd src/citeproc/js && npm run dist)";
 
-  meta = with lib; {
+  meta = with stdenv.lib; {
     description = "An implementation of the Language Server Protocol for LaTeX";
     homepage = https://texlab.netlify.com/;
     license = licenses.mit;
diff --git i/pkgs/top-level/all-packages.nix w/pkgs/top-level/all-packages.nix
index ecaae36923a..a5fe4201441 100644
--- i/pkgs/top-level/all-packages.nix
+++ w/pkgs/top-level/all-packages.nix
@@ -10383,6 +10383,7 @@ in
   texi2mdoc = callPackage ../tools/misc/texi2mdoc { };
 
   texlab = callPackage ../development/tools/misc/texlab {
+    inherit (darwin.apple_sdk.frameworks) Security;
     texlab-citeproc-build-deps = nodePackages."texlab-citeproc-build-deps-../tools/misc/texlab/citeproc";
   };
 ```
