From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 18 Jan 2019 13:15:55 +0000
Message-ID: <48637.rc249038169@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249038169
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/elementary.nix b/nixos/modules/services/x11/desktop-managers/elementary.nix
> @@ -0,0 +1,201 @@
> [...]
> +    services.xserver.displayManager.lightdm.greeters.elementary.enable = mkDefault true;
> +
> +    # If not set manually Pantheon session cannot be started
> +    # Known issue of https://github.com/NixOS/nixpkgs/pull/43992
> +    services.xserver.desktopManager.default = mkForce "pantheon";
> +
> +    services.xserver.displayManager.sessionCommands = ''
> +      if test "$XDG_CURRENT_DESKTOP" = "Pantheon"; then

@jtojnar  I recall you mentioning that I needed to change this and now I also see https://github.com/NixOS/nixpkgs/commit/cdd266c73bee26b6cd7e092da9a4cc0f34237434
