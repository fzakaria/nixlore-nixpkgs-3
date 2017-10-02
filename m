From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Mon, 02 Oct 2017 13:59:23 +0000
Message-ID: <29865.rc142146166@nixpkgs.nixlore.dev>
In-Reply-To: <29865.rc142033773@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.rc142033773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142146166
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
> @@ -0,0 +1,122 @@
> [...]
> +    else
> +    cfg.configFile;
> +
> +in {
> +  options.services.traefik = {
> +    enable = mkEnableOption "Traefik web server";
> +
> +    configFile = mkOption {

I just want keep the API we expose simple as we have to deal every option stable in future to not break configuration. But secrets is a good point for storing the configuration outside of nix store: https://docs.traefik.io/configuration/backends/web/#basic-authentication
