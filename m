From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 22 Dec 2026 23:30:33 +0000
Message-ID: <531657.r6464208817@nixpkgs.nixlore.dev>
In-Reply-To: <531657@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#pullrequestreview-6464208817
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222233033.2kaGLV23NEbXhrfiR1fZg4DhatDhCWGPhnZtkLQMLPs@z>

I moved immich to `fetchPnpmCache` to test it, and it seems to have built, but there are some possibly concerning warnings:
- `.../node_modules/better-sqlite3 install: prebuild-install warn install tunneling socket could not be established, cause=connect ENETUNREACH 0.0.163.89:80 - Local (0.0.0.0:0)` (is mitm-proxy affecting other programs?)
- ```
	immich> Error: ERR_PNPM_FETCH_404
	immich>
	immich>   x installing dependencies
	immich>   `-> Failed to resolve dependency tree: GET https://registry.npmjs.org/
	immich>       @biomejs%2Fbiome: Not Found - 404
	immich>   help: @biomejs/biome is not in the npm registry, or you have no permission
	immich>         to fetch it.
	immich>
	immich>         No authorization header was set for the request.
  ```

This happened during the install phase, probably due to sharp? Anyway, this is for immich v3. The latest `master` already has immich v4, which probably won't have these warnings, but probably something that warrants a bit more investigation.

Good news tho: I updated pnpm 12, and immich/vencord/vesktop still built fine! So at least that's an improvement over the existing tooling.

---

What do you think are the main blockers for this to be merged? I feel like this is the best approach we have at the moment, especially considering how fast upstream changes things. The registries should be pretty stable, so I don't see many ways this approach could fail in the future. It is also the approach taken with `prefetch-npm-deps`.

Are there any metadata endpoints that we don't cover with pnpm-mirror that we should? It might bloat the FOD now, but maybe save some headaches in the future.
I don't think we cache any [packuments](https://github.com/npm/registry/blob/main/docs/REGISTRY-API.md#getpackage) right now. I know npm is using these endpoints now, but I guess pnpm is not? Regardless, we should look at the `prefetch-npm-deps` tooling, it seems very similar to what we want (can we reuse it?).
