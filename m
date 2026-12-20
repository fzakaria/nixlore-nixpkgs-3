From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchPnpmDeps is broken and should be removed
Date: Sun, 20 Dec 2026 19:04:42 +0000
Message-ID: <605171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605171
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220190442.6C3EB5AHFT245Kh0nbWcpag_rhyng3CvcnwLbNjmtQg@z>

As evident by PRs such as #569968 and #604673 updating pnpm has become basically impossible in its current state. It has also become too big (as in too popular) to just drop in nixpkgs.

pnpm development has accelerated significantly due to heavy use of LLMs by upstream, which also means that the amount of regressions has increased substantially. At the same time, our tooling (`fetchPnpmDeps`) relies on the pnpm store which is not promised to be stable. In fact, many little changes to the store format are currently blocking #569968 and are the reason I am starting this discussion.

I think we need to replace our tooling. I have proposed #531657 (`fetchPnpmCache`) already which aims to introduce an alternative fetcher and config hook. So far it has not received a lot of feedback so we are unable to move forward at this moment.

fetchPnpmCache relies on https://github.com/Scrumplex/pnpm-mirror which is a fairly simple program that downloads all packages listed in a `pnpm-lock.yaml` file into a directory structure that [`mitm-cache`](https://search.nixos.org/packages?channel=unstable&query=mitm-cache#show=mitm-cache) can use to serve it to a "real" pnpm during `pnpmCacheConfigHook`'s configure phase.

## Open points

### `pnpm-mirror` shouldn't belong to @Scrumplex

It should be probably be moved into a common organization to avoid [XKCD 2347](https://xkcd.com/2347/). Not sure if nix-community is the right home, as the project is fairly general-purpose and may even be used by other distributions and package ecosystems.

Where should it go?

### Any alternatives?

Perhaps there are alternatives I have not considered yet?

## Proposed transition

1. Introduce `fetchPnpmCache`
1. Create tracking issue to migrate affected packages
1. Upgrade all pnpm versions and block usage of `fetchPnpmDeps` with newer (mostly incompatible) pnpm versions
1. (after some time) Deprecate `fetchPnpmDeps` (throw eval warnings)
1. Drop after 27.05 branch-off

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605171
