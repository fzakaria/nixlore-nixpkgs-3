From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.at-spi2-core: fix service not found error
Date: Sat, 02 Sep 2017 09:54:34 +0000
Message-ID: <28856.rc136692821@nixpkgs.nixlore.dev>
In-Reply-To: <28856.rc136692062@nixpkgs.nixlore.dev>
References: <28856@nixpkgs.nixlore.dev> <28856.rc136692062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28856#discussion_r136692821
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/gnome3/at-spi2-core.nix b/nixos/modules/services/desktops/gnome3/at-spi2-core.nix
> @@ -34,6 +34,8 @@ with lib;
>  
>      services.dbus.packages = [ pkgs.at_spi2_core ];
>  
> +    systemd.packages = [ pkgs.at_spi2_core ];

It is a user service (located in `$out/lib/systemd/user/at-spi-dbus-bus.service`).
