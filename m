From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Thu, 10 Dec 2026 19:18:47 +0000
Message-ID: <591174.rc4877828367@nixpkgs.nixlore.dev>
In-Reply-To: <591174.patch.ad5c3d7d9380@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.patch.ad5c3d7d9380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4877828367
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210191847.VY5g2s6gOIkK3VOACH_J9t0vySc3HusNhRvY0pYjvPk@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -609,6 +511,105 @@ in
> [...]
> +                    rm -rf $out/{.env,cache} ${appDir}/{log,public/cache,public/images}
> +                    ln -s ${cfg.dataDir}/.env ${appDir}/.env
> +                    ln -s ${cfg.dataDir}/public/cache ${appDir}/public/cache
> +                    ln -s ${cfg.dataDir}/public/images ${appDir}/public/images
> +                    ln -s ${cfg.logDir} ${appDir}/log
> +                    ln -s ${cfg.runtimeDir}/cache ${appDir}/cache
> +                    # Expose PHP Composer for scripts
> +                    mkdir -p $out/bin

does `$out/bin` not exist already in the `postInstall`?
