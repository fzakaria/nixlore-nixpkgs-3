From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.03] haskellPackages.arbtt: 0.10.1 -> 0.10.2
Date: Wed, 20 Mar 2019 22:12:48 +0000
Message-ID: <57874.rc267567775@nixpkgs.nixlore.dev>
In-Reply-To: <57874.patch.31a58683525e@nixpkgs.nixlore.dev>
References: <57874@nixpkgs.nixlore.dev> <57874.patch.31a58683525e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57874#discussion_r267567775
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1156,7 +1156,22 @@ self: super: {
>  
>    xmonad-extras = doJailbreak super.xmonad-extras;
>  
> -  arbtt = doJailbreak super.arbtt;
> +  arbtt = overrideCabal super.arbtt (drv: {

This is way too complicated. Just copy the relevant bit of `haskell-packages.nix` that updates `arbtt` from https://github.com/NixOS/nixpkgs/commit/e98e4d21fa6744da13cd08fd4ebf585fdcdb19c2 into the release branch.
