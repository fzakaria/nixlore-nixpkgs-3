From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 24 Apr 2019 10:12:39 +0000
Message-ID: <60151.rc278052958@nixpkgs.nixlore.dev>
In-Reply-To: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r278052958
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +    ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c $out/config.yaml -g -r $out/registration.yaml
> +  '';
> +
> +in
> +{
> +  options.services.mautrix-telegram = {
> +    enable = mkEnableOption {

Same problem as described here: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r278038049
