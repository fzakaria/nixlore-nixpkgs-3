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
Message-ID: <20260823180536.zU1jIV_BF9NyWoIZbmWXN2z4KVDQ4J-TuziPyCg_usI@z>

Split `t3code` into `t3code-cli` (server and web UI) and `t3code-desktop` (Electron app). Keep `t3code` as a warning alias for `t3code-desktop`.

- The CLI derivation runs `pnpm exec vp run --filter t3 build` (which includes `apps/web` via upstream's task graph) and does not build desktop artifacts or reference Electron.
- `installPhase` clears `node_modules` and runs `pnpm install --offline --prod --ignore-scripts --frozen-lockfile --filter t3` (adding `--filter @t3tools/desktop` only when `enableDesktop` is true), and strips `*.map` files. This drops dev/build tooling and desktop/mobile dependencies from the installed runtime tree (`t3code-cli.unwrapped` shrinks to 389 MiB on `aarch64-linux` with zero Electron packages).
- Only the desktop variant runs `build:desktop`, installs desktop artifacts, and wraps Electron. The shared `pnpmDeps` fetch hash remains unchanged.
- Retains upstream `0.1.17` source, dependency hashes, provider wrappers, resource monitor, browser configuration, shell completions, and desktop integration.

Validation for `a96cc52c2bcd`:
- Rebased onto current `master` with the 0.1.17 packaging from #589125 (merged as `663133e`), including the capture helpers, the system-browser patch, and the Chromium browser wrapper.
- `nixfmt --check`, `keep-sorted` on `aliases.nix`, and `git diff --check` pass.
- Complete `t3code-cli` derivation graphs on `x86_64-linux` and `aarch64-linux` contain zero Electron derivations; `t3code-desktop` graphs include Electron. Both variants set `T3CODE_CLOUDFLARED_PATH`, `T3CODE_TELEMETRY_ENABLED=false` by default, the resource-monitor path, and the browser paths.
- Fresh x86_64-linux builds of the wrapped `t3code-cli` and `t3code-desktop` passed, including the desktop install check. `t3 --version` reports `t3 v0.1.17` in both.
- ARM: the final wrapped `t3code-cli` aarch64-linux derivation evaluates with the CLI build command (`vp run --filter t3 build`, no `build:desktop`) and the intended wrapper environment. Full cross-builds from an x86_64 host currently fail in unrelated dependencies (`gh`, `chromium`, `nodejs`) before reaching the t3code derivations, so no fresh ARM build is claimed for this revision.
- No desktop runtime test is claimed for this revision.

Assisted by Antigravity (Gemini 4 Neon); human-reviewed and locally verified on x86_64-linux.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
