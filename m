From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librespot: init a 0.1.1
Date: Mon, 27 Apr 2020 10:23:40 +0000
Message-ID: <86105.rc415692910@nixpkgs.nixlore.dev>
In-Reply-To: <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
References: <86105@nixpkgs.nixlore.dev> <86105.patch.031a1e6c8aa2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86105#discussion_r415692910
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/librespot.nix b/nixos/modules/services/audio/librespot.nix
> @@ -0,0 +1,205 @@
> [...]
> +        + optionalString (cfg.mixer-index != null) "--mixer-index ${toString cfg.mixer-index} "
> +        + optionalString (cfg.inital-volume != null) "--inital-volume ${toString cfg.inital-volume} "
> +        + optionalString (cfg.enable-volume-normalisation) "--enable-volume-normalisation "
> +        + optionalString (cfg.normalisation-pregain != null) "--normalisation-pregain ${toString cfg.normalisation-pregain} "
> +        + optionalString (cfg.linear-volume) "--linear-volume "
> +        + optionalString (cfg.disable-gapless) "--disable-gapless "
> +        + optionalString (cfg.zeroconf-port != null) "--zeroconf-port ${toString cfg.zeroconf-port} "
> +        + optionalString (cfg.proxy != null) "--proxy ${toString cfg.proxy} "

Most of these arguments should be escaped via `escapeShellArg`.
Also `backend` option would be great.
Consider this example: `librespot -n "Librespot Speaker" -b 160 --backend subprocess --device "ffplay -i -  -f s16le -ac 2 -nodisp"`
