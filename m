From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Wed, 04 Oct 2017 10:52:41 +0000
Message-ID: <29865.rc142638761@nixpkgs.nixlore.dev>
In-Reply-To: <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142638761
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -24,38 +23,35 @@ in {
> [...]
>      configOptions = mkOption {
>        description = ''
>          Config for Traefik.
>        '';
>        type = types.attrs;
> +      default = {
> +        defaultEntryPoints = ["http"];
> +        entryPoints.http.address = ":80";

Also this configuration does nothing it is good to have a nice to have a running example by default (Even if it just for testing new versions of traefik).
