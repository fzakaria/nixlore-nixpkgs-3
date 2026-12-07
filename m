From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/67] `rocmPackages_10`: package set init for 10.0
Date: Mon, 07 Dec 2026 23:06:36 +0000
Message-ID: <598757.rc4833382663@nixpkgs.nixlore.dev>
In-Reply-To: <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
References: <598757@nixpkgs.nixlore.dev> <598757.patch.4b6c3e5ae49f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598757#discussion_r4833382663
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207230636.R3K-OlnLqvxh78UcPrTrf6ZTFOjNznjW17nxIJ8nTVQ@z>

> diff --git a/pkgs/development/rocm-modules/10/composable_kernel/base.nix b/pkgs/development/rocm-modules/10/composable_kernel/base.nix
> @@ -43,8 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
>      exit 1
>    '';
>  
> +  preConfigure = lib.optionalString buildTests ''
> +    # copy so build doesn't fail on unwritable gtest directory

```suggestion
  # copy so build doesn't fail on unwritable gtest directory
  preConfigure = lib.optionalString buildTests ''
```
Nit: keep comments out of Nix strings.
