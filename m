From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sun, 02 Feb 2020 09:08:07 +0000
Message-ID: <75827.rc373830793@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc366770219@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc366770219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r373830793
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -122,18 +120,28 @@ in buildPythonPackage rec {
> [...]
>    '';
>  
> +  # Use pytorch's custom configurations
> +  dontUseCmakeConfigure = true;
> +
> +  BUILD_NAMEDTENSOR = true;
> +  BUILD_DOCS = buildDocs;
> +  USE_MKLDNN = mklSupport;

I compiled this PR with the following change:

```diff
diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
index bb98f4ecffc..817141abc10 100644
--- a/pkgs/development/python-modules/pytorch/default.nix
+++ b/pkgs/development/python-modules/pytorch/default.nix
@@ -1,6 +1,7 @@
 { stdenv, fetchurl, fetchgit, buildPythonPackage, python, pythonOlder,
   cudaSupport ? false, cudatoolkit ? null, cudnn ? null, nccl ? null, magma ? null,
   mklSupport ? false, mkl ? null, openblas ? null,
+  mklDnnSupport ? true,
   openMPISupport ? false, openmpi ? null,
   buildBinaries ? false,
   buildDocs ? false,
@@ -135,7 +136,7 @@ in buildPythonPackage rec {
 
   BUILD_NAMEDTENSOR = true;
   BUILD_DOCS = buildDocs;
-  USE_MKLDNN = mklSupport;
+  USE_MKLDNN = mklDnnSupport;
   preBuild = with lib.strings; concatStringsSep "\n" [
     ''export CMAKE_PREFIX_PATH="$CMAKE_PREFIX_PATH:${if mklSupport then mkl else openblas}"''
     "python setup.py build --cmake-only"
```

And it works as expected, without any dependency on Intel MKL.
