From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/docker-registry: add configuration options to support image deletions
Date: Mon, 26 Mar 2018 14:40:03 +0000
Message-ID: <37871.rc177114373@nixpkgs.nixlore.dev>
In-Reply-To: <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
References: <37871@nixpkgs.nixlore.dev> <37871.patch.afd3136e8efe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37871#discussion_r177114373
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/docker-registry.nix b/nixos/modules/services/misc/docker-registry.nix
> @@ -41,15 +102,11 @@ in {
> [...]
> -        REGISTRY_HTTP_ADDR = "${cfg.listenAddress}:${toString cfg.port}";
> -        REGISTRY_STORAGE_FILESYSTEM_ROOTDIRECTORY = cfg.storagePath;
> -      } // cfg.extraConfig;
> -
> -      script = ''
> -        ${pkgs.docker-distribution}/bin/registry serve \
> -          ${pkgs.docker-distribution.out}/share/go/src/github.com/docker/distribution/cmd/registry/config-example.yml
> +      environment = cfg.extraConfig;

actually we should drop this and merge the `extraConfig` with the configuration tree
