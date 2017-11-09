From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add support for default routing
Date: Thu, 09 Nov 2017 05:22:57 +0000
Message-ID: <31250.rc149869293@nixpkgs.nixlore.dev>
In-Reply-To: <31250.rc149575107@nixpkgs.nixlore.dev>
References: <31250@nixpkgs.nixlore.dev> <31250.rc149575107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31250#discussion_r149869293
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wireguard.nix b/nixos/modules/services/networking/wireguard.nix
> @@ -227,13 +227,16 @@ let
>  
>              (optionals (values.allowedIPsAsRoutes != false) (map (peer:
>              (map (allowedIP:
> -            "${ipCommand} route replace ${allowedIP} dev ${name} table ${values.table}"
> +            if (allowedIP == "0.0.0.0/0") || (builtins.match "[0:]+/0" allowedIP != null)
> +            then "${pkgs.wireguard}/bin/wg-default add ${name} ${allowedIP}"

Also, this added behavior that isn't configurable and magically kicks in when specific allowedIPs are set is undesirable because not everyone would want to use fwmarks and ip rules in this case.
