From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.13.0
Date: Sun, 22 Nov 2026 13:08:02 +0000
Message-ID: <553137.rc4658227396@nixpkgs.nixlore.dev>
In-Reply-To: <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4658227396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122130802.yPgLY0G01CbPUVo9qynmLiGabRYWS8OQjxoHC7Hg8rw@z>

> diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  # workspace-internal packages (e.g. @neon-internals/cli-core@0.0.0,
> +  # @neon-internals/env-core@0.0.26, @neon/e2e-harness@0.0.0). These don't
> +  # exist on the npm registry but the published package.json still lists
> +  # them in devDependencies, which makes npm refuse to resolve the dep
> +  # tree. Strip any devDep whose version starts with "0.0." (the
> +  # cli's prod deps are unaffected: all 1.x, 2.x, or 3.x, etc.).
> +  # Use `node` instead of `jq` so the postPatch works in the
> +  # npmDeps derivation too (jq isn't in that derivation's PATH).

This could also be 2 lines and less wavy
