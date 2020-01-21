From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-settings-daemon: init at 4.4.0
Date: Tue, 21 Jan 2020 01:43:55 +0000
Message-ID: <78144.rc368778735@nixpkgs.nixlore.dev>
In-Reply-To: <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
References: <78144@nixpkgs.nixlore.dev> <78144.patch.2e2b4d39fc33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78144#discussion_r368778735
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix b/pkgs/desktops/cinnamon/cinnamon-settings-daemon/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    libgnomekbd
> +    libnotify
> +    libxklavier
> +    pulseaudio
> +    systemd
> +    upower
> +    dconf
> +  ];

I believe we're missing these:
* cups (for cups support)
* polkit
* librsvg (it's present by propagation but it should still be here)
* libwacom xf86_input_wacom (wacom support)
* xorg.libXext (seeing a it PKG_CHECK_MODULES)
* xorg.libX11
* xorg.libXi
* xorg.libXtst
* xorg.libXfixes
* fontconfig
