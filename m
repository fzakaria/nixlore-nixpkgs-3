From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Tue, 10 Dec 2019 21:44:18 +0000
Message-ID: <53843.rc356293895@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356293895
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/default.nix b/nixos/modules/services/x11/window-managers/default.nix
> @@ -59,15 +59,14 @@ in
> [...]
> -        description = "Default window manager loaded if none have been chosen.";
> -        apply = defaultWM:
> -          if any (w: w.name == defaultWM) cfg.session then
> -            defaultWM
> -          else
> -            throw "Default window manager (${defaultWM}) not found.";
> +        description = ''
> +          Deprecated: Please use <xref linkend="opt-services.xserver.displayManager.defaultSession"/> instead.

Can the deprecated be bold?
