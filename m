From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 03 Jan 2020 15:27:33 +0000
Message-ID: <75827.rc362849190@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc362532780@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc362532780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r362849190
X-GitHub-Login: stites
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

Wheels are supported! That's how pytorch is distributed with pip and various configurations can be found at [pytorch.org](https://pytorch.org).  I just always assumed that building from source was the preferred nix way.

Is there a good example which depends on third-party C/C++-libraries you can point me to? searching the github repository seems noisy.

The python section makes it look like I should pass `format="wheel"` -- is it possible to simply do this and fetch the source with `fetchPypi`?
