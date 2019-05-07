From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 07 May 2019 21:59:42 +0000
Message-ID: <60788.rc281845757@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc281811050@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc281811050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r281845757
X-GitHub-Login: ghost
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

It's actually not so easy to tell if it should be enabled or disabled by default. If it stays enabled by default, I think we have to add a check that mastodon itself is enabled before setting the options.
I thought I had left it disabled by default, but now that I think about it it should probably stay enabled, because the service is not really usable without a correctly configured reverse proxy.
