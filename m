From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Add nixpkgs.pkgs option
Date: Mon, 29 Jan 2018 14:10:36 +0000
Message-ID: <33700.rc164440496@nixpkgs.nixlore.dev>
In-Reply-To: <33700.rc164439251@nixpkgs.nixlore.dev>
References: <33700@nixpkgs.nixlore.dev> <33700.rc164439251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33700#discussion_r164440496
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -42,12 +44,47 @@ let
>      merge = lib.mergeOneOption;
>    };
>  
> -  _pkgs = import ../../.. config.nixpkgs;
> +  pkgsType = mkOptionType {
> +    name = "nixpkgs";
> +    description = "An evaluation of NixPkgs; the top level attribute set of packages";

So Nixpkgs is the odd one out. Fixed.
