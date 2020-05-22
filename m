From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Fri, 22 May 2020 17:58:18 +0000
Message-ID: <76542.rc429383191@nixpkgs.nixlore.dev>
In-Reply-To: <76542.rc429347403@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev> <76542.rc429347403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#discussion_r429383191
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -8,11 +8,12 @@ let
> [...]
>    cfg = config.networking;
>  
> -  localhostMapped4 = cfg.hosts ? "127.0.0.1" && elem "localhost" cfg.hosts."127.0.0.1";
> -  localhostMapped6 = cfg.hosts ? "::1"       && elem "localhost" cfg.hosts."::1";
> -
>    localhostMultiple = any (elem "localhost") (attrValues (removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]));
>  
> +  localhostHostname = # Note: The FQDN (canonical hostname) has to come first:

I've added a possible improvement.
