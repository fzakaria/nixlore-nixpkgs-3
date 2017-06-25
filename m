From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minio service
Date: Sun, 25 Jun 2017 17:43:01 +0000
Message-ID: <26848.rc123904626@nixpkgs.nixlore.dev>
In-Reply-To: <26848.rc123904215@nixpkgs.nixlore.dev>
References: <26848@nixpkgs.nixlore.dev> <26848.rc123904215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26848#discussion_r123904626
X-GitHub-Login: bachp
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

@Mic92 You are right, the puprose was to create the data directory if it doesn't already exists.
But I think a `chown` without `-R` would be sufficient. I will change that.
