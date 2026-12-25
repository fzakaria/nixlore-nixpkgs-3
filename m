From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Fri, 25 Dec 2026 17:36:27 +0000
Message-ID: <531657.c8072445724@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#issuecomment-8072445724
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I moved immich to `fetchPnpmCache` to test it, and it seems to have built, but there are some possibly concerning warnings:
> 
>     * `.../node_modules/better-sqlite3 install: prebuild-install warn install tunneling socket could not be established, cause=connect ENETUNREACH 0.0.163.89:80 - Local (0.0.0.0:0)` (is mitm-proxy affecting other programs?)
> 
>     * ```
>         immich> Error: ERR_PNPM_FETCH_404
>         immich>
>         immich>   x installing dependencies
>         immich>   `-> Failed to resolve dependency tree: GET https://registry.npmjs.org/
>         immich>       @biomejs%2Fbiome: Not Found - 404
>         immich>   help: @biomejs/biome is not in the npm registry, or you have no permission
>         immich>         to fetch it.
>         immich>
>         immich>         No authorization header was set for the request.
>       ```

I have set `pnpm_config_verify_deps_before_run=false` in the config hook to solve this.
