From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] supersync: init at 20.4.0
Date: Thu, 24 Dec 2026 13:47:27 +0000
Message-ID: <606922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606922
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224134727.kGuAW3NXjUmlkDgAAsBm-1ZI8VWhTwEuXF8lycm4iHk@z>

Adds [SuperSync](https://github.com/super-productivity/super-productivity/tree/v20.4.0/packages/super-sync-server), the sync server for Super Productivity.

The build uses a server-only workspace lockfile (`package.json` / `package-lock.json` next to the package) and the sparse checkout of the three needed workspace packages, so it doesn't need the whole frontend dependency tree. It builds the workspace packages, generates the Prisma client, runs the TypeScript build, prunes dev dependencies, and installs the server plus a `supersync-migrate` wrapper.

Upstream pins `@prisma/client` and the Prisma CLI to 5.22.0, while nixpkgs currently only carries source-built `prisma-engines_6`/`_7`. The package therefore includes an internal `prisma-engines.nix` helper that source-builds the matching 5.22.0 engines (based on the old nixpkgs 24.11 expression, with the same metrics 0.23.1 bump used by `prisma-engines_6` and system sqlite). This avoids binary downloads and `autoPatchelf`, and works on any Unix platform.

A small patch lets the server direct its writable `public/` directory via `SUPERSYNC_PUBLIC_DIR`, so the NixOS service can keep generated `index.html`/`privacy.html` in its state directory while the store remains read-only. Upstream has an open coordinated Prisma migration in super-productivity/super-productivity#11327; once that lands, the internal engine pin can be dropped in favor of nixpkgs' current `prisma-engines`.

## Things done

- [x] Built on `x86_64-linux` (`supersync` and the source-built Prisma 5.22 engines).

AI assistance: the derivation was drafted with `pi`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606922
base-commit: fd174b72b83995b48278c012946dc9cf85ff2211
