From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 18 Jan 2019 15:25:38 +0000
Message-ID: <48637.rc249081325@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc249038169@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc249038169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249081325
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

> I am not particularly sure why did we remove the check altogether instead of using jtojnar@f08717f. Perhaps so it could be re-used from Pantheon?

I don't think we can even combine these desktops on a single system anyway so having the check here shouldn't be needed.

Though if we land the gnome-flashback stuff I'd think we'd need tho check back for GNOME.
