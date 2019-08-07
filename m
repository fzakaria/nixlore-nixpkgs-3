From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Wed, 07 Aug 2019 20:43:58 +0000
Message-ID: <65724.c519261693@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-519261693
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently, buildPhase is not null because I've set it to make $makeFlags build-release I guess this is the reason I don't see any tests going on. Do you agree @worldofpeace that buildPhase should be overridden like this?

I've already responded to that in https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518669684
But I just realized that what we need to set is `buildFlags = [ "build-release" ];`, though maybe there should be a `buildTarget` because the name isn't semantically correct for this purpose.

The reason the checks weren't run is because the default `checkPhase` needs `foundMakefile=1` else it prints that message you've seen. And the default `buildPhase` would have set this.

Updated patch that I tested
```diff
diff --git a/pkgs/tools/security/sequoia/default.nix b/pkgs/tools/security/sequoia/default.nix
index c1ee16f996c..5d9ffca6937 100644
--- a/pkgs/tools/security/sequoia/default.nix
+++ b/pkgs/tools/security/sequoia/default.nix
@@ -51,9 +51,13 @@ rustPlatform.buildRustPackage rec {
     "PREFIX=${placeholder ''out''}"
   ];
 
+  buildFlags = [
+    "build-release"
+  ];
+
   LIBCLANG_PATH = "${llvmPackages.libclang}/lib";
 
-  preConfigure = ''
+  postPatch = ''
     # otherwise, the check fails because we delete the `.git` in the unpack phase
     substituteInPlace openpgp-ffi/Makefile \
       --replace 'git grep' 'grep -R'
@@ -62,17 +66,17 @@ rustPlatform.buildRustPackage rec {
       --replace '-O0 -g -Wall -Werror' '-g'
     substituteInPlace ffi/examples/Makefile \
       --replace '-O0 -g -Wall -Werror' '-g'
-  '' + lib.optionalString pythonSupport ''
-    installFlags="PYTHONPATH=$PYTHONPATH:$out/${pythonPackages.python.sitePackages}"
+  '';
+
+  preInstall = lib.optionalString pythonSupport ''
+    export installFlags="PYTHONPATH=$PYTHONPATH:$out/${pythonPackages.python.sitePackages}"
   '' + lib.optionalString (!pythonSupport) ''
-    installFlags="PYTHON=disable"
+    export installFlags="PYTHON=disable"
   '';
 
   # Don't use buildRustPackage phases, only use it for rust deps setup
   configurePhase = null;
-  buildPhase = ''
-    make $makeFlags build-release
-  '';
+  buildPhase = null;
   doCheck = true;
   checkPhase = null;
   installPhase = null;

```
