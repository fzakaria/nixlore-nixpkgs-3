From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Thu, 05 Sep 2019 23:20:18 +0000
Message-ID: <68147.rc321523498@nixpkgs.nixlore.dev>
In-Reply-To: <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev> <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#discussion_r321523498
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -386,6 +394,12 @@ in {
>            networking.networkmanager.dns = "dnsmasq"
>          '';
>        }
> +      { assertion = !config.networking.wireless.iwd.enable;
> +        message = ''
> +          Only one option to enable iwd is allowed: networking.wireless.iwd.enable

Can you put  markdown code blocks around the options?
