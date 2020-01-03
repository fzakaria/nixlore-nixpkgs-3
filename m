From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 03 Jan 2020 17:24:51 +0000
Message-ID: <75827.rc362891452@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc362532780@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc362532780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r362891452
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -122,18 +120,28 @@ in buildPythonPackage rec {
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  BUILD_NAMEDTENSOR = true;
> +  BUILD_DOCS = buildDocs;
> +  USE_MKLDNN = mklSupport;
> +  preBuild = with lib.strings; concatStringsSep "\n" [
> +    ''export CMAKE_PREFIX_PATH="$CMAKE_PREFIX_PATH:${if mklSupport then mkl else openblas}"''
> +    "python setup.py build --cmake-only"

In general yes, it's preferred to build from source. On reason to keep the source build is to be able to configure the package for things like CUDA or changing blas implementation. Also, tests are usually distributed with the source distribution.

But if you can correctly link a wheel, and it works as intended then that's definitely a possible route.
