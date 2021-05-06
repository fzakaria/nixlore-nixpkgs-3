From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.cjdns: add missing, optional login & peerName attribute
Date: Thu, 06 May 2021 11:30:17 +0000
Message-ID: <75242.rc627336003@nixpkgs.nixlore.dev>
In-Reply-To: <75242.patch.7409f9bab374@nixpkgs.nixlore.dev>
References: <75242@nixpkgs.nixlore.dev> <75242.patch.7409f9bab374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75242#discussion_r627336003
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -12,8 +12,18 @@ let
> [...]
> +        description = "Authorized password to the opposite end of the tunnel.";
> +      };
> +      login = mkOption {
> +        default = "";
> +        type = types.str;
> +        description = "(optional) name your peer has for you";
> +      };
> +      peerName = {

`mkOption` missing
