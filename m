From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/startx: init
Date: Wed, 03 Oct 2018 16:28:17 +0000
Message-ID: <47773.rc222378616@nixpkgs.nixlore.dev>
In-Reply-To: <47773.patch.f52d9f30f4f6@nixpkgs.nixlore.dev>
References: <47773@nixpkgs.nixlore.dev> <47773.patch.f52d9f30f4f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47773#discussion_r222378616
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/startx.nix b/nixos/modules/services/x11/display-managers/startx.nix
> @@ -0,0 +1,44 @@
> [...]
> +  config = mkIf cfg.enable {
> +    services.xserver = {
> +      exportConfiguration = true;
> +      displayManager.job.execCmd = "";
> +      displayManager.lightdm.enable = lib.mkForce false;
> +    };
> +    systemd.services.display-manager.enable = false;
> +    environment.systemPackages =  with pkgs; [ xorg.xinit ];

orthogonal to this pr it would be nice to have something similar for wayland based sessions.
