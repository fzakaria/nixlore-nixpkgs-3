From: "1zun4" <1zun4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] liquidlauncher: init at 0.8.0
Date: Thu, 01 Oct 2026 16:19:07 +0000
Message-ID: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261001161907.S-WvFadlJ1Qi4sFguN0ftxMkp08OgXT1CPdI6sQjc7I@z>

Custom Minecraft launcher for LiquidBounce: https://github.com/CCBlueX/LiquidLauncher (I maintain it upstream).

`liquidlauncher-unwrapped` is the Tauri build, `liquidlauncher` wraps it in an FHS env since the launcher downloads and runs a JRE, LWJGL natives and CEF at runtime.

Updated to 0.8.0 (Cargo workspace layout, `aarch64-linux` and `x86_64-linux` both supported). Built with the upstream flake, which uses the same recipe, on x86_64-linux and aarch64-linux CI: https://github.com/CCBlueX/LiquidLauncher/actions/runs/49967748120

Written with AI assistance, see the `Assisted-by` trailers.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569083
base-commit: e9f3a6802a9411362bc63c27e57fca9792126a3e
