From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sat, 11 May 2019 07:01:21 +0000
Message-ID: <60788.rc283085285@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc283051556@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc283051556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r283085285
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,339 @@
> [...]
> +  };
> +
> +in {
> +
> +  options = {
> +    services.mastodon = {
> +      enable = lib.mkEnableOption "Mastodon federated social network";
> +      configureNginx = lib.mkEnableOption ''

I'm a bit confused, where should this text go instead? There is only one description/name for one option or is there a separate attribute for an extended description?
Until now it was intended to describe the alternative in the description of configureNginx, since I didn't know where to put it.
