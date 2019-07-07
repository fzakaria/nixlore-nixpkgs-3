From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] deepin.startdde: init at 5.0.1
Date: Sun, 07 Jul 2019 02:55:42 +0000
Message-ID: <63813.rc300848049@nixpkgs.nixlore.dev>
In-Reply-To: <63813.r258606518@nixpkgs.nixlore.dev>
References: <63813@nixpkgs.nixlore.dev> <63813.r258606518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63813#discussion_r300848049
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/deepin.nix b/nixos/modules/services/x11/desktop-managers/deepin.nix
> @@ -0,0 +1,94 @@
> [...]
> +    services.gnome3.gnome-keyring.enable = true;
> +    services.upower.enable = config.powerManagement.enable;
> +    programs.dconf.enable = true;
> +    networking.networkmanager.enable = true;
> +
> +    fonts.fonts = with pkgs; [ noto-fonts ];
> +
> +    environment.systemPackages = with pkgs; [

We're going to need to get this to work without libraries in `systemPackages`.
