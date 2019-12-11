From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/displayManager: introduce defaultSession
Date: Wed, 11 Dec 2019 15:11:00 +0000
Message-ID: <53843.rc356653686@nixpkgs.nixlore.dev>
In-Reply-To: <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
References: <53843@nixpkgs.nixlore.dev> <53843.patch.8dc5ff7dcfd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53843#discussion_r356653686
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -297,18 +250,50 @@ in
> [...]
> +          desktops = installedSessions;
> +          sessionNames = concatMap (p: p.providedSessions) cfg.displayManager.sessionPackages;
> +          # We do not want to force users to set defaultSession when they have only single DE.
> +          autologinSession =
> +            if cfg.displayManager.defaultSession != null then
> +              cfg.displayManager.defaultSession
> +            else if cfg.displayManager.sessionData.sessionNames != [] then
> +              head installedSessions

This is a derivation, not a list.
