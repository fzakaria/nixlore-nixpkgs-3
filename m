From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] haskell: get cabal-install 3.0.0.0 building on ghc-8.6.5 and ghc-8.8.1
Date: Wed, 28 Aug 2019 13:29:14 +0000
Message-ID: <67624.rc318580123@nixpkgs.nixlore.dev>
In-Reply-To: <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
References: <67624@nixpkgs.nixlore.dev> <67624.patch.f88e075bae43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624#discussion_r318580123
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix
> @@ -137,10 +132,6 @@ self: super: {
>      url = "https://raw.githubusercontent.com/hvr/head.hackage/master/patches/optparse-applicative-0.14.3.0.patch";
>      sha256 = "068sjj98jqiq3h8h03mg4w2pa11q8lxkx2i4lmxivq77xyhlwq3y";
>    });
> -  HTTP = appendPatch (doJailbreak super.HTTP) (pkgs.fetchpatch {

This patch is no longer needed because hackage-packages.nix has a recent version of HTTP.
