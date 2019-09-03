From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 03 Sep 2019 00:46:19 +0000
Message-ID: <60788.rc320060372@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319765065@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r320060372
X-GitHub-Login: flokli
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

Shouldn't a user be able to manually do that via
```nix
{
  systemd.services.mastodon-init-db.environment.RAILS_ENV = lib.MkForce "development";
  systemd.services.mastodon-streaming.environment.RAILS_ENV = lib.MkForce "development";
  systemd.services.mastodon-web.environment.RAILS_ENV = lib.MkForce "development";
  systemd.services.mastodon-sidekiq.environment.RAILS_ENV = lib.MkForce "development";
}
```
(or a subset of that) anyways?
