From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: networking.services: Add vpnc module
Date: Fri, 17 Jan 2020 18:40:20 +0000
Message-ID: <77892.rc368079653@nixpkgs.nixlore.dev>
In-Reply-To: <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
References: <77892@nixpkgs.nixlore.dev> <77892.patch.428dcc80a61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77892#discussion_r368079653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpnc.nix b/nixos/modules/services/networking/vpnc.nix
> @@ -0,0 +1,97 @@
> [...]
> +    ip route add default dev tun0 proto static scope link metric 50
> +    if [ ! -d /var/run/vpnc ]; then
> +      mkdir -p /var/run/vpnc
> +    fi
> +    echo -ne $LOCAL_GATEWAY > /var/run/vpnc/LOCAL_GATEWAY
> +  '';
> +  down = pkgs.writeScript "down" ''
> +    #!${pkgs.bash}/bin/bash

stdenv.shell, same as above.
