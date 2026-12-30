From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlamp-server: 0.43.0 -> 0.47.0
Date: Wed, 30 Dec 2026 15:42:19 +0000
Message-ID: <557707.r6562661696@nixpkgs.nixlore.dev>
In-Reply-To: <557707@nixpkgs.nixlore.dev>
References: <557707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557707#pullrequestreview-6562661696
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream v0.47.0 exists, tagged 2026-12-21. The diff is the version plus four hashes (source, Go vendor, frontend and Electron npm deps), nothing else.

Two things before this can go in:

1. The only `nixpkgs-review` on this PR (2026-10-23, when it was at 0.46.0) built `headlamp-server` on both Linux targets but failed `headlamp-frontend` with `npm error code ENOTCACHED` on `update-browserslist-db`, and `headlamp` with it. Nothing has built the 0.47.0 frontend or Electron app since; the CI on this head only builds shell, docs and lib. My #547527 carries lockfile handling (`npm-lockfile-fix` on `app/package-lock.json`, `npmDepsFetcherVersion = 2`) that a hash-only bump does not have, and it also predates the `finalAttrs` rewrite of `headlamp-server` on master, so one of the two needs to be rebased onto the other.
2. The 0.47.0 backward-compatibility notes are about server deployments (read-only container filesystem, legacy Cluster Inventory config dropped, Helm request limits and per-user repositories). The one a desktop user can hit: Headlamp now rejects administrator kubeconfigs that overlap or are symlinked into its managed kubeconfig path (upstream #9601, #9241).

I have not built anything from this PR.
