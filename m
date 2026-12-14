From: "al1h3n" <al1h3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] horizon-launcher: init at 0.2.109
Date: Mon, 14 Dec 2026 17:43:29 +0000
Message-ID: <602406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602406
X-GitHub-Login: al1h3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214174329.DGrMYUsyA1DkJA0248Pn4QfOQZPNf0QjoYZDYB0NzSw@z>

horizon-launcher: init at 0.2.109

Homepage: https://playhorizon.dev
Source: https://github.com/horizon-rust/horizon (tag `launcher@0.2.109`)

Horizon is an open-source (LGPL-3.0-or-later) reimplementation of Minecraft: Java Edition in Rust. The launcher installs, prepares and starts Horizon builds; players supply their own copy of Minecraft: Java Edition, and Horizon ships no Mojang files.

Upstream only offers a flake today. This adds the launcher to nixpkgs so it can be installed with `environment.systemPackages` or `nix profile add`.

Packaging notes:

- `horizon-launcher-unwrapped` builds the launcher's own Cargo workspace (`launcher/`) from the tagged monorepo source. `HORIZON_LAUNCHER_VERSION`/`HORIZON_LAUNCHER_TAG` are set because upstream stamps the version from the tag in CI and keeps `Cargo.toml` at 0.2.0. dlopen'd graphics libraries are added to the RPATH.
- `horizon-launcher` wraps it in `buildFHSEnv`, the same way upstream's flake does: the launcher downloads prebuilt game binaries and Mojang's Java runtime, and compiles native mods with a downloaded Rust toolchain plus the system C compiler and pkg-config.
- Self-update is disabled: the launcher already recognises `/nix/store` as package-managed, and `HORIZON_LAUNCHER_NO_SELF_UPDATE=1` makes it explicit.
- `passthru.updateScript` uses `nix-update-script` with `--version-regex=launcher@(.*)`, since the repository also carries game tags (`vX.Y.Z`).
- Tests are disabled: they need network access and a GPU-backed window. `versionCheckHook` runs `horizon-launcher --version`.

The first commit adds me to the maintainer list; I will maintain both packages.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602406
base-commit: bb463d6c503ec012d5804824fc99ab260a733d58
