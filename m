From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 07 May 2019 20:14:34 +0000
Message-ID: <60788.rc281811546@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc281811050@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc281811050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r281811546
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

It should actually be disabled by default I think. But replacing nginx with something else is really not in the scope of this I think, because upstream also only supports nginx and has no documentation available on how to use something else.
