From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update: meguca, quicktemplate, statik, hydron -> Convert to buildGoModule
Date: Thu, 29 Aug 2019 09:53:09 +0000
Message-ID: <67666.rc318983704@nixpkgs.nixlore.dev>
In-Reply-To: <67666.rc318871259@nixpkgs.nixlore.dev>
References: <67666@nixpkgs.nixlore.dev> <67666.rc318871259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67666#discussion_r318983704
X-GitHub-Login: teto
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

floats seem indeed fine https://godoc.org/github.com/bakape/meguca/config#ServerConfigs (u64 type would have been fine if range is a concern).
