From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Tue, 21 Apr 2020 21:56:19 +0000
Message-ID: <85225.rc412519255@nixpkgs.nixlore.dev>
In-Reply-To: <85225.patch.cfad151ac562@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.patch.cfad151ac562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r412519255
X-GitHub-Login: flokli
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

What is this trying to fix? Usually, `network.target` should be sufficient.
