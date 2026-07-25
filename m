From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] npm-cache-prefetch: allow to fetch multiple lock files into single cache
Date: Sat, 25 Jul 2026 20:10:19 +0000
Message-ID: <545734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545734
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260725201019.FL9mqJcMPVhnNxtLhhypO6w6z6DevdUKG4N2u9NuLeg@z>

Fix https://github.com/NixOS/nixpkgs/issues/471535

Target staging due to rebuilding many npm-based packages.

No change needed for content-v2, because in that, files are strictly content hashed. However, index-v5 buckets chunk index desriptors into files, by hash prefix, which can lead to collisions when doing multiple fetches to a single cache.

This commit replaces the unconditional write to the cache index with upsert logic.

**Disclosure**: This PR has been vibe coded.

I'm putting it up in Draft, in order to hopefully get some co-ownership and I'll do a self-review to the best of my abilities.

I've built openvscode-server with it, and the effect is undeniable:

Before:
```
± nix-build . -A openvscode-server.npmCache
± du -hs result/
7.4G    result/
```
With https://github.com/NixOS/nixpkgs/commit/130801c0a9e29c023c0e0227cf6afc25459e9b00 and https://github.com/NixOS/nixpkgs/commit/6f3340592f54cc01c25c3eeb93d4ab147b63cb7c
```
± nix-build . -A openvscode-server.npmCache
± du -hs result/
3.7G    result/
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545734
base-commit: 516a329649f19ac9033bffbd7d8a16d2d6202516
