From: "vessd" <vessd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimi-code: init at 2.4.0
Date: Mon, 16 Nov 2026 10:18:09 +0000
Message-ID: <556629.rc4584470670@nixpkgs.nixlore.dev>
In-Reply-To: <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
References: <556629@nixpkgs.nixlore.dev> <556629.patch.4f1f9ae7a8c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556629#discussion_r4584470670
X-GitHub-Login: vessd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261116101809.JSjp8FUUwU2OI6dqzHbsR4TcX64en9DBsYfZesLRe9Q@z>

> diff --git a/pkgs/by-name/ki/kimi-code/package.nix b/pkgs/by-name/ki/kimi-code/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +    # The bundle leaves its runtime dependencies (chokidar, qrcode and ws)
> +    # external, so ship them in a production-only node_modules next to it.
> +    pnpm config set --location=project injectWorkspacePackages true
> +    pnpm --filter=@moonshot-ai/kimi-code --offline --prod --no-optional --ignore-scripts \
> +      deploy "$TMPDIR/kimi-code"
> +    # Drop pnpm state files that hold timestamps and build paths
> +    rm --recursive "$TMPDIR/kimi-code/node_modules"/{.bin,.modules.yaml,.pnpm-workspace-state-v1.json}

```suggestion
```
.modules.yaml/.pnpm-workspace-state-v1.json are now stripped automatically by the pnpmStripInstallState hook added in #556271.
