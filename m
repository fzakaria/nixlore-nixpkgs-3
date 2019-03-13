From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: bump pandoc dependency to 2.7
Date: Wed, 13 Mar 2019 16:45:32 +0000
Message-ID: <57587.rc265225991@nixpkgs.nixlore.dev>
In-Reply-To: <57587.rc265218366@nixpkgs.nixlore.dev>
References: <57587@nixpkgs.nixlore.dev> <57587.rc265218366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57587#discussion_r265225991
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -165,8 +165,7 @@ self: super: {
>      then dontCheck (overrideCabal super.hakyll (drv: {
>        testToolDepends = [];
>      }))
> -    # https://github.com/jaspervdj/hakyll/issues/491
> -    else dontCheck super.hakyll;
> +    else appendPatch super.hakyll ./patches/hakyll-version-bounds.patch;

That makes sense. Fixed it.
