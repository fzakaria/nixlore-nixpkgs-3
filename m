From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Wed, 08 May 2019 03:09:17 +0000
Message-ID: <60788.rc281899420@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc281811050@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc281811050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r281899420
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,330 @@
> [...]
> +
> +in {
> +
> +  options = {
> +    services.mastodon = {
> +      enable = lib.mkEnableOption "Mastodon federated social network";
> +      configureNginx = lib.mkOption {
> +        description = "Use nginx as reverse proxy for mastodon";

I would be pretty surprised if I went to enable mastodon and ended up with nginx running without warning, given that I already have Caddy set up to listen on ports 80/443 and nginx would try to use those ports as well, which wouldn't work. I'd prefer to have this default to `false` with appropriate documentation.

It's also worth pointing out that the nginx configuration used here relies on the structured vhosts, and if I have nginx configured using a custom config file instead then it wouldn't work.

Mastodon may only document how to use nginx, but the actual proxy requirements can be inferred from the nginx config file and replicated using other reverse proxies. Even if you don't document the exact requirements here, you could link to the Mastodon documentation on how to set up the reverse proxy.
