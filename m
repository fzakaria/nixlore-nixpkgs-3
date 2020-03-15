From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sun, 15 Mar 2020 20:14:11 +0000
Message-ID: <80447.rc392708227@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r392708227
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -657,6 +653,25 @@ in {
>    };
>  
>    config = mkIf cfg.enable {
> +    assertions = [
> +      { assertion = hasLocalPostgresDB -> config.services.postgresql.enable;

The only remark: If a config has `postgresql.enable = true` for another service, this message will not be shown.
Only a check of the system logs will point to the missing database. We cannot check for everything :woman_shrugging:
