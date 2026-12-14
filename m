From: "wrbbz" <wrbbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] biome: 2.6.8 -> 2.6.10
Date: Mon, 14 Dec 2026 15:55:16 +0000
Message-ID: <594874.r6334171778@nixpkgs.nixlore.dev>
In-Reply-To: <594874@nixpkgs.nixlore.dev>
References: <594874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594874#pullrequestreview-6334171778
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built with `nixpkgs-review` on x86_64-linux and aarch64-darwin; `biome` and its dependents build on both.

The `silverfort-client` failures in the report below are not build breaks: its source is a `requireFile` `.deb` that I don't have, so it could not be built.

@ungeskriptet `silverfort-client` runs `biome format` on the minified `main.js` before applying `dont-delete-envfile.patch` and `https-proxy-support.patch`, so a change in biome's formatting can stop them from applying. Could you check that both patches still apply with biome 2.6.10?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594874`
Commit: `4be7fdf76368719ecb0d8ccbf7ab663601a42f1f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- silverfort-client

  ✅ 3 packages built:

- biome
- vscode-extensions.biomejs.biome
- commafeed

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- silverfort-client

  ✅ 2 packages built:

- biome
- vscode-extensions.biomejs.biome

Reviewed-by: wrbbz <wrbbz@users.noreply.github.com>
