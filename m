From: "Pdzly" <Pdzly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] clamui: init at 0.6.2-unstable-2026-12-21
Date: Mon, 21 Dec 2026 11:41:13 +0000
Message-ID: <605463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605463
X-GitHub-Login: Pdzly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221114113.DR3oKzWr0IzfFpeQDHACyMTdQ9oYb2mnGD0rE8vIOCs@z>

Adds [ClamUI](https://clamui.com) ([source](https://github.com/linx-systems/clamui)), a Tauri desktop interface for the ClamAV antivirus tools, and the `programs.clamui` NixOS module.

The GUI is built with the store paths of its own privileged helper and polkit policy, so it only runs the helper from the same derivation. The module installs the package, enables polkit and the pkexec wrapper (default), and leaves ClamAV itself to `services.clamav`.

I am the upstream author and the maintainer. Upstream tracks this in linx-systems/clamui#652.

Disclaimer: I use AI in the makings of ClamUI, i did this PR myself to abide with the AI policy. I only let AI research for me the documentation.

The package pins an upstream master commit (`0.6.2-unstable-2026-12-21`), because the Nix support landed after v0.6.2. I will switch to a release tag once upstream cuts one.

`doCheck = false`: the upstream test suite calls host tools by FHS paths (`/usr/bin/chown` etc.), which the sandbox lacks. Upstream runs it in CI.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux (evaluates, not built)
  - [ ] aarch64-darwin (not supported)
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`
  - [ ] Ran `nixpkgs-review` on this PR.
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests]: `nixosTests.clamui`
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [NixOS Release Notes]
  - [x] Module addition: when adding a new NixOS module.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/605463
base-commit: 1c6d74420af11040c7b3eb94865e1ef7ecc28049
