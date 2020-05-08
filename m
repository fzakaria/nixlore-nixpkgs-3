From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Fri, 08 May 2020 12:12:14 +0000
Message-ID: <86686.rc422108257@nixpkgs.nixlore.dev>
In-Reply-To: <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.patch.c5ad189cd533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r422108257
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy.nix b/nixos/modules/services/web-servers/caddy.nix
> @@ -50,28 +79,37 @@ in {
> [...]
> +        See https://caddyserver.com/docs/conventions#file-locations.
>        '';
>      };
>  
>      package = mkOption {
> -      default = pkgs.caddy;
> -      defaultText = "pkgs.caddy";
> +      default = pkgs.caddy2;

Hm, I'm wondering about this. Changing old configurations to `caddy2` is a breaking change, but at the same time, I'm well aware that Caddy 1 probably won't be supported during 20.09 release lifetime, and probably will be removed (or at the very least, marked as insecure).

I think defaulting to Caddy 2 is the right choice, but I would appreciate having the validation with `caddy validate` to inform about breakage during 20.03 to 20.09 upgrade, instead of deploying broken configuration.

Because it is a breaking change, it should be noted in https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2009.xml.
