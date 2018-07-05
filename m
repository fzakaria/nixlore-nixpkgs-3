From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oauth2_proxy: add nginx vhost module
Date: Thu, 05 Jul 2018 17:28:05 +0000
Message-ID: <42775.rc200430217@nixpkgs.nixlore.dev>
In-Reply-To: <42775.patch.2fec84825438@nixpkgs.nixlore.dev>
References: <42775@nixpkgs.nixlore.dev> <42775.patch.2fec84825438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42775#discussion_r200430217
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/oauth2_proxy_nginx.nix b/nixos/modules/services/security/oauth2_proxy_nginx.nix
> @@ -0,0 +1,64 @@
> +{ pkgs, config, lib, ... }:
> +with lib;
> +let
> +  cfg = config.services.oauth2_proxy.nginx;
> +in
> +{
> +  options.services.oauth2_proxy.nginx = {
> +    proxy = mkOption {

Are there cases where this can be something other than `config.services.oauth2_proxy.httpAddress`?
