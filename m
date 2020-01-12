From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix paperless, python.pkgs.django_extensions
Date: Sun, 12 Jan 2020 01:04:23 +0000
Message-ID: <77470.rc365550672@nixpkgs.nixlore.dev>
In-Reply-To: <77470.patch.7b7dcf3a330b@nixpkgs.nixlore.dev>
References: <77470@nixpkgs.nixlore.dev> <77470.patch.7b7dcf3a330b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77470#discussion_r365550672
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
> @@ -122,10 +122,12 @@ in
> [...]
> -      "d '${cfg.dataDir}' - ${cfg.user} ${cfg.user} - -"
> +    systemd.tmpfiles.rules = let
> +      group = config.users.users.${cfg.user}.group;
> +    in [
> +      "d '${cfg.dataDir}' - ${cfg.user} ${group} - -"
>      ] ++ (optional cfg.consumptionDirIsPublic
> -      "d '${cfg.consumptionDir}' 777 ${cfg.user} ${cfg.user} - -"
> +      "d '${cfg.consumptionDir}' 777 ${cfg.user} ${group} - -"

If this directory is 777 anyway (which is an… interesting choice), why not just make it root:root so you don’t have to worry about users?
