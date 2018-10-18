From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 01:55:10 +0000
Message-ID: <48637.rc226147678@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc226128891@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc226128891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226147678
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,228 @@
> [...]
> +with lib;
> +
> +let
> +
> +  cfg = config.services.xserver.desktopManager.elementary;
> +
> +  # Remove packages of ys from xs, based on their names
> +  removePackagesByName = xs: ys:

btw, this exact function is in gnome3, lxqt, and mate modules.
