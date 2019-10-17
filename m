From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-fortisslvpn: create the local state directory
Date: Thu, 17 Oct 2019 22:00:30 +0000
Message-ID: <71298.rc336246435@nixpkgs.nixlore.dev>
In-Reply-To: <71298.rc336246162@nixpkgs.nixlore.dev>
References: <71298@nixpkgs.nixlore.dev> <71298.rc336246162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71298#discussion_r336246435
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -25,7 +25,7 @@ let
>    enableIwd = cfg.wifi.backend == "iwd";
>  
>    # /var/lib/misc is for dnsmasq.leases.
> -  stateDirs = "/var/lib/NetworkManager /var/lib/dhclient /var/lib/misc";
> +  stateDirs = "/var/lib/NetworkManager /var/lib/dhclient /var/lib/misc /var/lib/NetworkManager-fortisslvpn";

Maybe in a later PR. I wanted this to be backportable, and thus the most simple possible fix.
