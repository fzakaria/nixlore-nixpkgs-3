From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phpfpm: revert #63156
Date: Sun, 30 Jun 2019 11:20:09 +0000
Message-ID: <63931.rc298829211@nixpkgs.nixlore.dev>
In-Reply-To: <63931.rc298828925@nixpkgs.nixlore.dev>
References: <63931@nixpkgs.nixlore.dev> <63931.rc298828925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63931#discussion_r298829211
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/pool-options.nix b/nixos/modules/services/web-servers/phpfpm/pool-options.nix
> @@ -0,0 +1,57 @@
> [...]
> +  fpmCfg = config.services.phpfpm;
> +in
> +
> +with lib; {
> +
> +  options = {
> +
> +    listen = mkOption {

This change would allow us to drop many of the `listen` configs and somehow streamline the socket locations for future modules
