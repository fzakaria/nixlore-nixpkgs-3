From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:39:11 +0000
Message-ID: <62153.rc289579005@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289579005
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> -          the local machine to advertise its presence and services
> -          (through the mDNS responder implemented by `avahi-daemon').
> -        '';
> -      };
> +    ipv4 = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''Whether to use IPv4'';

```suggestion
      description = "Whether to use IPv4.";
```
