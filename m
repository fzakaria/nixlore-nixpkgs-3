From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minio service
Date: Sun, 25 Jun 2017 17:26:51 +0000
Message-ID: <26848.rc123904215@nixpkgs.nixlore.dev>
In-Reply-To: <26848.patch.c0936074574b@nixpkgs.nixlore.dev>
References: <26848@nixpkgs.nixlore.dev> <26848.patch.c0936074574b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26848#discussion_r123904215
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/minio.nix b/nixos/modules/services/web-servers/minio.nix
> @@ -0,0 +1,69 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      preStart = ''
> +        # Make sure directories exist with correct owner
> +        mkdir -p ${cfg.configDir}
> +        chown -R minio:minio ${cfg.configDir}
> +        mkdir -p ${cfg.dataDir}
> +        chown -R minio:minio ${cfg.dataDir}

Is not this an expensive operation, if `dataDir` contains a lot of files? It also defeats the necessity to allocate static uid/gid numbers.
