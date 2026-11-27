From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.22.2
Date: Fri, 27 Nov 2026 02:22:53 +0000
Message-ID: <553137.rc4715049041@nixpkgs.nixlore.dev>
In-Reply-To: <553137.rc4658227396@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.rc4658227396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4715049041
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127022253.JvvT5S7Df4kQ8goQo05wujhHC3JaLiuQw8VJxe-MTDw@z>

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

This was due to a long comment block. Fixed
