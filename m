From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 20:16:02 +0000
Message-ID: <68935.rc324865393@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324865393
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -97,23 +93,17 @@ self: super: {
> [...]
>      url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/regex-tdfa-1.2.3.1.patch";
>      sha256 = "1lhas4s2ms666prb475gaw2bqw1v4y8cxi66sy20j727sx7ppjs7";
>    });
> -  attoparsec = appendPatch (doJailbreak super.attoparsec) (pkgs.fetchpatch {
> -    url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/attoparsec-0.13.2.2.patch";
> -    sha256 = "13i1p5g0xzxnv966nlyb77mfmxvg9jzbym1d36h1ajn045yf4igl";
> -  });
> +  attoparsec = super.attoparsec;

and here
