From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Mon, 14 Jan 2019 11:40:59 +0000
Message-ID: <53843.rc247461505@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r247461505
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -319,6 +319,38 @@ in
> [...]
> +              defaultPackage
> +            else
> +              defaultDmWm;
> +        example = "gnome";
> +        description = "Default graphical session (only effective for LightDM and SDDM).";
> +        apply = d: let
> +            sessionNames = cfg.displayManager.session.names ++
> +              (concatMap (p: p.providedSessions) cfg.displayManager.sessionPackages);

I'm abusing `apply` here a bit to get a sane error message. Could move it to the type check, but would still need an explicit throw to get an error which actually tells the user what's wrong.
