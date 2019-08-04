From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Sun, 04 Aug 2019 14:44:32 +0000
Message-ID: <65860.rc310390322@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310390322
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,140 @@
> [...]
> +    # Surf Kiosk Display: Wrap around surf browser and turn your
> +    # system into a browser screen in KIOSK-mode.
> +
> +    # default download URI for all display screens if not configured individually
> +    DEFAULT_WWW_URI="${cfg.defaultWwwUri}"
> +
> +    # Enforce fixed resolution for all displays (default: not set):
> +    ${if cfg.defaultResolution == "" then ''

So this option and the one below it say `default: not set` so maybe we can get away with not even having those two options?
