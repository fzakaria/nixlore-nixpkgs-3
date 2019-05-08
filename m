From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Wed, 08 May 2019 05:41:09 +0000
Message-ID: <60788.rc281919595@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc281811050@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc281811050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r281919595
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

As you wish, let's see if anyone else complains about it being disabled by default later. 
I'm just wondering where I should add that documentation.
