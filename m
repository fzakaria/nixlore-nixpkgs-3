From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 03 Sep 2019 08:35:25 +0000
Message-ID: <60788.rc320152157@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319765065@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r320152157
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,339 @@
> +{ config, lib, pkgs, ... }:
> +
> +let
> +  cfg = config.services.mastodon;
> +
> +  env = {
> +    RAILS_ENV = "production";
> +    NODE_ENV = "production";

I'm not sure if this would have a higher priority than EnvironmentFile.
But now that you mention it, I would like to expose the environment variables as a NixOS option.
