From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Wed, 22 Apr 2020 12:38:45 +0000
Message-ID: <85225.rc412944580@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc412519255@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc412519255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r412944580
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

`network.target` should be fine in most cases, and if services are misbehaving, I'd rather see them fixed instead of using `network-online.target` here - See https://bugzilla.redhat.com/show_bug.cgi?id=1119787#c0 for an explanation.
