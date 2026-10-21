From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.crytic-compile: enable __structuredAttrs, use finalAttrs
Date: Wed, 21 Oct 2026 00:20:34 +0000
Message-ID: <531784.rc4331726684@nixpkgs.nixlore.dev>
In-Reply-To: <531784.patch.db132ebf6478@nixpkgs.nixlore.dev>
References: <531784@nixpkgs.nixlore.dev> <531784.patch.db132ebf6478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531784#discussion_r4331726684
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261021002034.hwa2B9BOyrhOenta_holKyu-2p5AQb14AVT14ExJA-8@z>

> diff --git a/pkgs/development/python-modules/slither-analyzer/default.nix b/pkgs/development/python-modules/slither-analyzer/default.nix
> @@ -60,6 +77,111 @@ buildPythonPackage (finalAttrs: {
>        --prefix PATH : "${lib.makeBinPath [ solc ]}"
>    '';
>  
> +  disabledTests = [
> +    # Require network

Can we please try to group them by file or so? That list is to long.
