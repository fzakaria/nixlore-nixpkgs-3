From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] NixOS: use overlays when nixpkgs.pkgs is set
Date: Mon, 05 Nov 2018 08:10:52 +0000
Message-ID: <49256.rc230659625@nixpkgs.nixlore.dev>
In-Reply-To: <49256.rc230616250@nixpkgs.nixlore.dev>
References: <49256@nixpkgs.nixlore.dev> <49256.rc230616250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49256#discussion_r230659625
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

I was going to add the assertion when I ran into #49765. I actually wrote the assertion yesterday, but forgot to push it here. I don't think it is necessary to add the other assertion about the host system.
