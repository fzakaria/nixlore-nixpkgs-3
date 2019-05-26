From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangodb: Add arangodb as a NixOS service
Date: Sun, 26 May 2019 19:56:21 +0000
Message-ID: <40167.rc287612162@nixpkgs.nixlore.dev>
In-Reply-To: <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
References: <40167@nixpkgs.nixlore.dev> <40167.patch.29c020286a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40167#discussion_r287612162
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/arangodb.nix b/nixos/modules/services/databases/arangodb.nix
> @@ -0,0 +1,63 @@
> [...]
> +        chown -R arangodb:arangodb ${cfg.dataDir}
> +        '';
> +
> +      script = ''
> +        exec ${pkgs.arangodb}/bin/arangod \
> +            --database.directory ${cfg.dataDir} \
> +            --javascript.app-path ${cfg.dataDir} \
> +            --log.file ${cfg.dataDir}/arangodb.log \

Is there a way to redirect output to standard system log (`journald`) as this is the standard in NixOS and preferred.

If there is no way to redirect output to `journald` instead of a log file does `arangodb` automatically rotate this log file?
