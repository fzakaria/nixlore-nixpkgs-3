From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] More GHC8.8.1 fixes
Date: Mon, 16 Sep 2019 20:15:42 +0000
Message-ID: <68935.rc324865256@nixpkgs.nixlore.dev>
In-Reply-To: <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
References: <68935@nixpkgs.nixlore.dev> <68935.patch.607410bf0c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68935#discussion_r324865256
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -97,23 +93,17 @@ self: super: {
> [...]
> -  happy = appendPatch super.happy (pkgs.fetchpatch {
> -    url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/happy-1.19.11.patch";
> -    sha256 = "16m659kxbq0s87ak2y1pqggfy67yfvcwc0zi3hcphf3v8735xhkk";
> -  });
> -  hedgehog = appendPatch super.hedgehog (pkgs.fetchpatch {
> -    url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/hedgehog-0.6.1.patch";
> -    sha256 = "04xwznd3lfgracfz68ls6vfm19rhq8fb74r6ii0grpv6cx4rr21i";
> +  happy = super.happy;

same here
