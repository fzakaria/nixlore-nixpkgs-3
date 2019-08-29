From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 03:40:14 +0000
Message-ID: <67666.rc318874393@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318871259@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318871259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r318874393
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/meguca.nix b/nixos/modules/services/web-servers/meguca.nix
> @@ -28,68 +28,122 @@ in with lib; {
> [...]
>      };
>  
> -    postgresArgsFile = mkOption {
> -      type = types.path;
> -      default = "/run/keys/meguca-postgres-args";
> -      example = "/home/okina/meguca/keys/postgres";
> -      description = "Postgresql connection arguments file.";
> +    cacheSize = mkOption {

Config file only supports float, has nothing to do with the limits of a mere 9,223,372,036,854,775,807.
