From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] avahi: set service directory and refactor module
Date: Fri, 31 May 2019 23:45:41 +0000
Message-ID: <62153.rc289579803@nixpkgs.nixlore.dev>
In-Reply-To: <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
References: <62153@nixpkgs.nixlore.dev> <62153.patch.49302dc5937e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62153#discussion_r289579803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -39,215 +37,242 @@ let
> [...]
> -        type = types.lines;
> -        description = ''
> -          Extra config to append to avahi-daemon.conf.
> -        '';
> +      domain = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = ''Whether to announce the locally used domain name for browsing by other hosts.'';

```suggestion
        description = "Whether to announce the locally used domain name for browsing by other hosts.";
```
