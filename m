From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Thu, 06 Jun 2019 23:06:55 +0000
Message-ID: <60151.rc291404346@nixpkgs.nixlore.dev>
In-Reply-To: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r291404346
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,58 @@
> [...]
> +  '';
> +
> +in
> +{
> +  options.services.mautrix-telegram = {
> +    enable = mkEnableOption "Mautrix-telegram, a bridge between Matrix and Telegram";
> +
> +    configOptions = mkOption {

An example and a default value would be nice here.

In particular, we could set `appservice.database` to `sqlite:////var/lib/mautrix-telegram/mautrix-telegram.db` by default to use an SQLite database placed in the StateDirectory of the service.
