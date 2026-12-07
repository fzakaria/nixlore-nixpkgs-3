From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 13:24:46 +0000
Message-ID: <598757.rc4825959077@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4825959077
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207132446.LmWBhml-DsJObFO4ef1wWuKYTzLDSyYRUy5J9x52ML0@z>

> diff --git a/pkgs/development/rocm-modules/10/clr/default.nix b/pkgs/development/rocm-modules/10/clr/default.nix
> @@ -238,33 +243,37 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      # All known and valid general GPU targets
>      # We cannot use this for each ROCm library, as each defines their own supported targets
> -    # See: https://github.com/ROCm/ROCm/blob/77cbac4abab13046ee93d8b5bf410684caf91145/README.md#library-target-matrix
> +    # See:
> +    # https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950
> +    # https://github.com/ROCm/rocm-docs/blob/docs/10.0.0/docs/data/gpus.yaml

Technically possible to fish the list out of here. Finding the right version of the file is the only hard part.
