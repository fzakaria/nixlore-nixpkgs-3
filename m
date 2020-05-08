From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/caddy: add support for Caddy v2
Date: Fri, 08 May 2020 14:13:49 +0000
Message-ID: <86686.rc422167061@nixpkgs.nixlore.dev>
In-Reply-To: <86686.rc422108257@nixpkgs.nixlore.dev>
References: <86686@nixpkgs.nixlore.dev> <86686.rc422108257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86686#discussion_r422167061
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

To be fair, I don't exactly know how to use Nix, but you may want to take a look at `pkgs/build-support/writers/default.nix`.

I believe that any command that returns an error code will interrupt the build. `caddy validate` returns error code 1 on an error, so it's sufficient to run `caddy validate`.

Of course, ensure `caddy validate` is only executed for Caddy 2, unless you want to write Caddy 1 specific code, which... I don't think is worth it.
