From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Thu, 02 Jan 2020 16:20:05 +0000
Message-ID: <75827.rc362532906@nixpkgs.nixlore.dev>
In-Reply-To: <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.patch.ecef2975e342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r362532906
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -165,38 +173,49 @@ in buildPythonPackage rec {
> [...]
> -    # Other tests which have been disabled in previous nix derivations of pytorch.
> -    # --exclude dataloader sparse torch utils thd_distributed distributed cpp_extensions
> -    ;
> +  checkPhase = with lib.strings; concatStringsSep " " [
> +    # MKL 2019.5-only workaround. See: https://github.com/NixOS/nixpkgs/issues/75611
> +    (optionalString (mklSupport && majorMinor mkl.version == "2019.5") "KMP_INIT_AT_FORK=FALSE ")
> +    cudaStubEnv
> +    "python test/run_test.py"

${python.interpreter}
