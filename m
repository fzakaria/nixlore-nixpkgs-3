From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:17:00 +0000
Message-ID: <53843.rc356281623@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356281623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -365,6 +373,60 @@ in
> [...]
>      };
> +
> +    services.xserver.displayManager.sessionPackages =
> +      let
> +        dms = filter (s: s.manage == "desktop") cfg.displayManager.session;
> +        wms = filter (s: s.manage == "window") cfg.displayManager.session;
> +
> +        # file executed by the

I believe this is an incomplete comment
