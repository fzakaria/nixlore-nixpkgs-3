From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: split desktop app into t3code-desktop and t3code-cli
Date: Sun, 23 Aug 2026 18:05:36 +0000
Message-ID: <555814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555814
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260823180536.cZDURzmKm6mZ42JHt9atXDBHkhmjrKnBaI3REWmZDks@z>

Split `t3code` into `t3code-cli` (server and web UI) and `t3code-desktop` (Electron app). Keep `t3code` as a warning alias for `t3code-desktop`.

- The CLI derivation runs `pnpm exec vp run --filter t3 build` (which includes `apps/web` via upstream's task graph) and does not build desktop artifacts or reference Electron.
- `installPhase` clears `node_modules` and runs `pnpm install --offline --prod --ignore-scripts --frozen-lockfile --filter t3` (adding `--filter @t3tools/desktop` only when `enableDesktop` is true), and strips `*.map` files. This drops dev/build tooling and desktop/mobile dependencies from the installed runtime tree (`t3code-cli.unwrapped` shrinks to 389 MiB on `aarch64-linux` with zero Electron packages).
- Only the desktop variant runs `build:desktop`, installs desktop artifacts, and wraps Electron. The shared `pnpmDeps` fetch hash remains unchanged.
- Retains upstream `0.1.8` source, dependency hashes, provider wrappers, resource monitor, shell completions, and desktop integration.

Validation for `bb28ce8a72b9`:
- `nixfmt --check` and `git diff --check` pass.
- Complete `t3code-cli.unwrapped` derivation graphs on `x86_64-linux` and `aarch64-linux` contain zero Electron derivations; `t3code-desktop` graphs include Electron.
- Fresh `aarch64-linux` build of `t3code-cli` succeeded (`/nix/store/183df2nrh0g9gzy9kfag54mb157p0yqr-t3code-cli-0.1.8`, unwrapped `/nix/store/gf2i4knf76vg7acxxmxmvkla1qmi1ag1-t3code-unwrapped-0.1.8`, 389 MiB total, zero Electron in runtime closure).
- `t3 --version` reports `t3 v0.1.8`, `node-pty` loads cleanly, and an isolated `t3 serve --mode web` returned HTTP 200 HTML on loopback before being stopped.
- `t3code-desktop.unwrapped` was verified via evaluation and `installPhase` inspection; no fresh desktop build or `x86_64-linux`/`aarch64-darwin` build is claimed for this revision.

Assisted by Antigravity (Gemini 4 Neon); human-reviewed and locally verified on `aarch64-linux`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/555814
base-commit: c6e440bd1c1627d9da21ba14cbde49e85dab05c6
