From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik create service
Date: Mon, 02 Oct 2017 11:05:14 +0000
Message-ID: <29865.rc142110403@nixpkgs.nixlore.dev>
In-Reply-To: <29865.rc142033773@nixpkgs.nixlore.dev>
References: <29865@nixpkgs.nixlore.dev> <29865.rc142033773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29865#discussion_r142110403
X-GitHub-Login: moredhel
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

I would like to have it if I am doing an incremental change over to nixos from my current orchestration system for configuration files.

The other issue is [secrets](https://docs.traefik.io/configuration/acme/), which one may want to store in a separate store. This can be worked around for sure, but this gives people an alternative, less invasive route to initially integrating Traefik.

Are there any specific reasons why you think we _shouldn't_ have this option?
Reasons that come to mind:
- complexity
- against the ethos of NixOs
- allowing bad habits & configuration drift

For:
- already complex setups with templates & config-file generation.
- lower barrier for entry to users wanting to keep using traefik as-is with minimal overhead.

These issues aren't unsolvable, in fact nix is very good at solving them.
I'm happy to remove it if you think it won't find any use.
