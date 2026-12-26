From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] nixos/sable: init
Date: Sat, 26 Dec 2026 17:56:55 +0000
Message-ID: <607711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607711
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **sable-next-wasm: init from sable-next-unwrapped**
- **sable-next-server: init at 26.12.3**
- **nixos/sable: init**
- **nixos/tests/sable: init**
- **sable-next-unwrapped: add bartoostveen as a maintainer**

Upstreams ([my module of](https://git.bartoostveen.nl/bart/nix-packages/commit/430955680c588d5245524c16b2b609c418c07e1b)) Sable in [server mode](https://docs.sable.moe/installation/server-mode/#configuration) to nixpkgs (now that the Sable frontend is in nixpkgs).

Splits `sable-next-unwrapped` into a separate WASM package and the actual Vite frontend, to prevent rebuilding and optimizing the WASM twice for the sake of enabling server support in Vite (as the Sable module overrides the `sable-next` package). This means we cannot use `pnpmBuildHook` anymore, as `prebuild` builds the WASM, so we only want to run `vite build`.

A small TODO is left: we still should have the NixOS tests check whether an endpoint of Sable is actually reachable, but I left that TODO as a comments as the tests already check whether the service works (and whether upgrading to a websocket connection and authenticating works). I think this is reasonable and this should be mergable for now.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607711
base-commit: a325b4f5c4a70eeae28b69b26a8995dd10a862a3
