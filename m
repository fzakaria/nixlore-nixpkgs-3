From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 16:33:35 +0000
Message-ID: <87730.rc424575315@nixpkgs.nixlore.dev>
In-Reply-To: <87730.rc424526810@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev> <87730.rc424526810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#discussion_r424575315
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/high-dpi.nix b/nixos/modules/hardware/video/high-dpi.nix
> @@ -0,0 +1,24 @@
> [...]
> +      "${pkgs.terminus_font}/share/consolefonts/ter-u28n.psf.gz";
> +
> +    # Needed when typing in passwords for full disk encryption
> +    console.earlySetup = mkDefault true;
> +    boot.loader.systemd-boot.consoleMode = mkDefault "max";
> +
> +    services.xserver.dpi = mkDefault 196;
> +    fonts.fontconfig.dpi = mkDefault 196;

Generally X11 is enabled even for pure-Wayland configurations (NixOS conflates "graphical environment" with "Xorg enabled" currently), so it's impossible to make configurations conditional on not using Wayland.
