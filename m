From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Fri, 18 Jan 2019 13:37:03 +0000
Message-ID: <48637.rc249044441@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc249038169@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc249038169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r249044441
X-GitHub-Login: jtojnar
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

The variable can contain multiple desktop names, I think I started the upstream sessions because of Flashback, which has something like `Flashback:GNOME`, not sure what Pantheon does.

I am not particularly sure why did we remove the check altogether instead of using https://github.com/jtojnar/nixpkgs/commit/f08717f98dfd19ab848cb29d7c507cbd9a27bcd7. Perhaps so it could be re-used from Pantheon?

https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410655127
https://github.com/NixOS/nixpkgs/pull/44497#issuecomment-410683470
