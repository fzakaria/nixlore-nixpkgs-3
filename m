From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sat, 08 Feb 2020 11:45:17 +0000
Message-ID: <76723.rc376705395@nixpkgs.nixlore.dev>
In-Reply-To: <76723.rc373876152@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.rc373876152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r376705395
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -4,56 +4,98 @@ with lib;
> [...]
>        description = ''
> -        Config for Traefik.
> +        Static configuration for Traefik.
>        '';
>        type = types.attrs;
>        default = {
> -        defaultEntryPoints = ["http"];
>          entryPoints.http.address = ":80";

To be honest, I didn't see anything `defaultEntryPoints` on the [official documentation site](https://docs.traefik.io/), so I skipped this.

This [issue](https://github.com/containous/traefik/issues/5184) on the official traefik GitHub repo supports this.
