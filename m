From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Traefik: 1.7.14 -> 2.2.0
Date: Sun, 02 Feb 2020 21:21:40 +0000
Message-ID: <76723.rc373876152@nixpkgs.nixlore.dev>
In-Reply-To: <76723.patch.1f61fbf3260d@nixpkgs.nixlore.dev>
References: <76723@nixpkgs.nixlore.dev> <76723.patch.1f61fbf3260d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76723#discussion_r373876152
X-GitHub-Login: kalbasit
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

Don't you need to set `entryPoints.web.address` like in the example case?
