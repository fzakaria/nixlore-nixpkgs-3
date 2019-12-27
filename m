From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 27 Dec 2019 14:24:59 +0000
Message-ID: <75827.rc361674691@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc360659400@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc360659400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r361674691
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -122,18 +120,28 @@ in buildPythonPackage rec {
> [...]
> +  # Use pytorch's custom configurations
> +  dontUseCmakeConfigure = true;
> +
> +  BUILD_NAMEDTENSOR = true;
> +  BUILD_DOCS = buildDocs;
> +  USE_MKLDNN = mklSupport;
> +  preBuild = with lib.strings; concatStringsSep "\n" [
> +    ''export CMAKE_PREFIX_PATH="$CMAKE_PREFIX_PATH:${if mklSupport then mkl else openblas}"''

Unfortunately, as you noted in https://github.com/NixOS/nixpkgs/pull/75827#discussion_r360659577, pytorch has it's own custom cmake configuration tooling.

From what I observed, you couldn't just add `mkl` or `openblas` to the buildinputs for pytorch. It will build, but the dependencies won't be hooked in and you will only observe failures during test time.
