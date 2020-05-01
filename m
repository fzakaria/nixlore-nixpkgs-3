From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pytorch: 1.2.0 -> 1.4.1, python3Packages.ignite: 0.2.1 -> 0.3.0
Date: Fri, 01 May 2020 00:48:12 +0000
Message-ID: <75827.rc418367007@nixpkgs.nixlore.dev>
In-Reply-To: <75827.rc414239938@nixpkgs.nixlore.dev>
References: <75827@nixpkgs.nixlore.dev> <75827.rc414239938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75827#discussion_r418367007
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -174,33 +201,44 @@ in buildPythonPackage rec {
> [...]
> -    + " --exclude utils" # utils requires git, which is not allowed in the check phase
> -
> -    # Other tests which have been disabled in previous nix derivations of pytorch.
> -    # --exclude dataloader sparse torch utils thd_distributed distributed cpp_extensions
> -    ;
> +  checkPhase = with lib.versions; with lib.strings; concatStringsSep " " [
> +    # MKL 2019.5-only workaround. See: https://github.com/NixOS/nixpkgs/issues/75611
> +    (optionalString (mklSupport && majorMinor mkl.version == "2019.5") "KMP_INIT_AT_FORK=FALSE ")

I have a few healthcare-related things going on right now and am not even sure I'll be able to go through too many more cycles of review -- this will need to be reviewed by the next person.
