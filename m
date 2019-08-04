From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 14:03:55 +0000
Message-ID: <65860.rc310388623@nixpkgs.nixlore.dev>
In-Reply-To: <65860.rc310386778@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.rc310386778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310388623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,88 @@
> [...]
> +  cfg = config.services.xserver.desktopManager.surf-display;
> +
> +  surfDisplayConf = ''
> +    # Surf Kiosk Display: Wrap around surf browser and turn your
> +    # system into a browser screen in KIOSK-mode.
> +
> +    # default download URI for all display screens if not configured individually
> +    DEFAULT_WWW_URI="${cfg.defaultWwwUri}"

For `DISPLAYS` it looks a little complicated, not sure what it does.

I'd leave that one up to `extraConfig`.
