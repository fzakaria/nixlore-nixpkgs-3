From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 20:15:33 +0000
Message-ID: <68935.rc324865195@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324865195
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -85,10 +84,7 @@ self: super: {
>      url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/regex-posix-0.95.2.patch";
>      sha256 = "006yli58jpqp786zm1xlncjsilc38iv3a09r4pv94l587sdzasd2";
>    });
> -  haskell-src-exts = appendPatch super.haskell-src-exts (pkgs.fetchpatch {
> -    url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/haskell-src-exts-1.21.0.patch";
> -    sha256 = "0alb28hcsp774c9s73dgrajcb44vgv1xqfg2n5a9y2bpyngqscs3";
> -  });
> +  haskell-src-exts = super.haskell-src-exts;

I think this won't do anything in an overlay and can be removed
