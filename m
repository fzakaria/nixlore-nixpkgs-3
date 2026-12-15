From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lume: init at 0.11.0
Date: Tue, 15 Dec 2026 13:03:06 +0000
Message-ID: <602366.rc4929809602@nixpkgs.nixlore.dev>
In-Reply-To: <602366.patch.5d53d13ac60b@nixpkgs.nixlore.dev>
References: <602366@nixpkgs.nixlore.dev> <602366.patch.5d53d13ac60b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602366#discussion_r4929809602
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lume/package.nix b/pkgs/by-name/lu/lume/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  makeWrapper,
> +  nix-update-script,
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {

suggestion: please add `strictDeps = true;` and `__structuredAttrs = true;` to the derivation in https://github.com/NixOS/nixpkgs/blob/5d53d13ac60b372a6add24e74eee767ca47d51b1/pkgs/by-name/lu/lume/package.nix#L9-L20, see [NPV-164](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164) and [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) for new packages.
