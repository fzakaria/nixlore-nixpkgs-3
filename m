From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Wed, 22 Apr 2020 04:54:24 +0000
Message-ID: <85225.rc412668896@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc412519255@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc412519255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r412668896
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/unit/default.nix b/nixos/modules/services/web-servers/unit/default.nix
> @@ -89,43 +89,49 @@ in {
>  
>      systemd.services.unit = {
>        description = "Unit App Server";
> -      after = [ "network.target" ];
> +      after = [ "network-online.target" ];

There were cases when the service did not strated after a reboot.
