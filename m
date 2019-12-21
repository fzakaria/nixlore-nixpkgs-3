From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Sat, 21 Dec 2019 17:31:45 +0000
Message-ID: <75827.rc360659577@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r360659577
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -122,18 +120,28 @@ in buildPythonPackage rec {
> [...]
> +
> +  BUILD_NAMEDTENSOR = true;
> +  BUILD_DOCS = buildDocs;
> +  USE_MKLDNN = mklSupport;
> +  preBuild = with lib.strings; concatStringsSep "\n" [
> +    ''export CMAKE_PREFIX_PATH="$CMAKE_PREFIX_PATH:${if mklSupport then mkl else openblas}"''
> +    "python setup.py build --cmake-only"
> +    "${cmake}/bin/cmake build -DBLAS=${if mklSupport then "MKL" else "OpenBLAS"}"

"BLAS" should be settable from the environment?
https://github.com/pytorch/pytorch/blob/700109eb630b79fd65cb93becb7f2d14f93bdb5c/tools/setup_helpers/cmake.py#L228
