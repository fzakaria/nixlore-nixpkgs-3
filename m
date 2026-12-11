From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Fri, 11 Dec 2026 11:22:52 +0000
Message-ID: <591174.rc4886971900@nixpkgs.nixlore.dev>
In-Reply-To: <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.patch.e258c8fead00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4886971900
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211112252.ktqe-oo0HgBQ_DIyawWkWtLlme8dasUPU8mAaIHf_gk@z>

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -609,6 +511,101 @@ in
> [...]
> +                  + /* bash */ ''
> +                    # Symlinking in our state directories
> +                    rm -rf $out/{.env,cache} ${appDir}/{log,public/cache,public/images}
> +                    ln -s ${cfg.dataDir}/.env ${appDir}/.env
> +                    ln -s ${cfg.dataDir}/public/cache ${appDir}/public/cache
> +                    ln -s ${cfg.dataDir}/public/images ${appDir}/public/images
> +                    ln -s ${cfg.logDir} ${appDir}/log
> +                    ln -s ${cfg.runtimeDir}/cache ${appDir}/cache

```suggestion
                    ln -s ${cfg.dataDir}/{.env, public/{cache, images}} ${appDir}                  
                    ln -s ${cfg.logDir} ${appDir}/log
                    ln -s ${cfg.runtimeDir}/cache ${appDir}
```
