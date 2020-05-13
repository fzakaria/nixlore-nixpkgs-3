From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 10:32:46 +0000
Message-ID: <87730.rc424337574@nixpkgs.nixlore.dev>
In-Reply-To: <87730.rc424325129@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev> <87730.rc424325129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#discussion_r424337574
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +    # Needed when typing in passwords for full disk encryption
> +    console.earlySetup = mkDefault true;
> +    boot.loader.systemd-boot.consoleMode = mkDefault "max";
> +
> +    services.xserver.dpi = mkDefault 196;
> +    fonts.fontconfig.dpi = mkDefault 196;
> +    environment.variables = mkDefault {

As far as I know QT now automatically detects the correct DPI by default. At least on my desktop it looks alright without further configuration.
