From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Mon, 05 Nov 2018 08:25:37 +0000
Message-ID: <49256.rc230662930@nixpkgs.nixlore.dev>
In-Reply-To: <49256.rc230616250@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.rc230616250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r230662930
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -54,20 +55,23 @@ let
>      check = builtins.isAttrs;
>    };
>  
> +  defaultPkgs = import ../../../pkgs/top-level/default.nix {
> +    inherit (cfg) config overlays localSystem crossSystem;
> +  };
> +
> +  finalPkgs = if opt.pkgs.isDefined then cfg.pkgs.appendOverlays cfg.overlays else defaultPkgs;

Regarding *whether we should*, this elegantly enables a use case [pointed out](https://github.com/NixOS/nixpkgs/pull/47684#discussion_r228699469) by aszlig for `nixosTest` where one of the machines has an *extra* overlay. So that is one reason why you can't set overlays yourself when you init pkgs.

We could support the other options but I can't tell at this point how well that would work.
