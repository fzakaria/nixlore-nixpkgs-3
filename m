From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Fri, 29 Sep 2017 16:18:48 +0000
Message-ID: <29865.rc141908977@nixpkgs.nixlore.dev>
In-Reply-To: <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.patch.3468c9e5cce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r141908977
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -0,0 +1,78 @@
> [...]
> +  configFile = pkgs.writeText "traefik.toml" cfg.config;
> +in {
> +  options.services.traefik = {
> +    enable = mkEnableOption "Traefik web server";
> +
> +    config = mkOption {
> +      default = "";
> +      example = ''

I agree with @globin that the using remarshal to convert nix to toml would be an a nice enhancement here.
