From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add high-dpi module
Date: Wed, 13 May 2020 10:09:33 +0000
Message-ID: <87730.rc424325129@nixpkgs.nixlore.dev>
In-Reply-To: <87730.patch.6b793af3d8ef@nixpkgs.nixlore.dev>
References: <87730@nixpkgs.nixlore.dev> <87730.patch.6b793af3d8ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87730#discussion_r424325129
X-GitHub-Login: markuskowa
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

Would it make sense to also set a variable for QT: `QT_AUTO_SCREEN_SCALE_FACTOR=1` ?
