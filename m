From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 14:52:55 +0000
Message-ID: <62153.rc289424154@nixpkgs.nixlore.dev>
In-Reply-To: <62153.rc289421965@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.rc289421965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289424154
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> -    systemd.sockets.avahi-daemon =
> -      { description = "Avahi mDNS/DNS-SD Stack Activation Socket";
> -        listenStreams = [ "/run/avahi-daemon/socket" ];
> -        wantedBy = [ "sockets.target" ];
> -      };
> +    environment.etc = (mapAttrs' (n: v: nameValuePair
> +      "avahi/services/${n}.service"
> +      (if builtins.substring 0 1 v == "/" then { source = v; } else { text = v; })

feel free to use this. it uses the existing type check from `lib.types` and only computes the attribute name instead of the entire set. :)
