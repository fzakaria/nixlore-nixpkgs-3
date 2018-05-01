From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docker-registry: add configuration options to support image deletions
Date: Tue, 01 May 2018 12:39:12 +0000
Message-ID: <37871.rc185212692@nixpkgs.nixlore.dev>
In-Reply-To: <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
References: <37871@nixpkgs.nixlore.dev> <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37871#discussion_r185212692
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -27,29 +66,55 @@ in {
> [...]
> +      description = "Enable delete for manifests and blobs.";
> +    };
> +
> +    enableRedisCache = mkEnableOption "redis as blob cache";
> +
> +    redisUrl = mkOption {
> +      type = types.str;
> +      default = "localhost:6479";

6379?
