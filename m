From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Mon, 05 Nov 2018 01:32:56 +0000
Message-ID: <49256.rc230616250@nixpkgs.nixlore.dev>
In-Reply-To: <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.patch.b60dccbf4f02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r230616250
X-GitHub-Login: matthewbauer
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

I'm not so sure about this. While I see the use case of setting pkgs and overlays, there's no reason you can't set overlays yourself when you init pkgs. Since we don't do this for config, crossSystem, or localSystem, it seems a little unexpected. We probably should have an assertion for those so that you don't set pkgs and something that has no effect.
