From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nixos/movim: finalPackage pattern + canonicalScheme + systemd-nspawn + fixups
Date: Fri, 11 Dec 2026 12:48:48 +0000
Message-ID: <591174.rc4887892427@nixpkgs.nixlore.dev>
In-Reply-To: <591174.rc4886971900@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev> <591174.rc4886971900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174#discussion_r4887892427
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211124848.4e2QHYWZT0PSzfwFpoIG-lpOVdqgpYtgvpHb9rG-Sbw@z>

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

This didn’t work for me. Not sure it’s providing _that_ much value to just explicitly list instead of POSIX expansion.
