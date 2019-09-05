From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Thu, 05 Sep 2019 23:16:45 +0000
Message-ID: <68147.rc321522694@nixpkgs.nixlore.dev>
In-Reply-To: <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev> <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#discussion_r321522694
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -35,6 +35,8 @@ let
>  
>      [device]
>      wifi.scan-rand-mac-address=${if cfg.wifi.scanRandMacAddress then "yes" else "no"}
> +    ${optionalString (cfg.wifi.backend != null)
> +      ''wifi.backend=${cfg.wifi.backend}''}

```suggestion
      "wifi.backend=${cfg.wifi.backend}"}
```
