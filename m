From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 10:20:37 +0000
Message-ID: <60788.rc319897216@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc319765065@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc319765065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319897216
X-GitHub-Login: alyssais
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

Mild disagree. I’m not sure running Mastodon through a NixOS-generated systemd service that has to be rebuilt every time you make a change is a reasonable development flow.
