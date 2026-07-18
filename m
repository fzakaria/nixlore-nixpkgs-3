From: "Ironship" <Ironship@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] wordhunter: init at 1.1.6
Date: Sat, 18 Jul 2026 15:01:47 +0000
Message-ID: <543250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543250
X-GitHub-Login: Ironship
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260718150147.3mBJBAtHC34SSAE_Ku7UIjiORGBfuNWew6NicKo07fw@z>

Adds Word Hunter 1.0.6, a local-first reader and vocabulary trainer.

The package wraps the upstream x86_64 AppImage, removes its bundled Syncthing executable, and uses the `syncthing` package from nixpkgs through `WORDHUNTER_SYNCTHING`. It also installs the desktop entry, icons, and AppStream metadata under stable names.

Validation performed against nixpkgs commit `e2db8789f543b90a35581583c29f29c44fa8c4f0`:

- formatted with `nixfmt`;
- `nixpkgs-vet`: `Validated successfully`;
- evaluated with `strictDeps = true`;
- built successfully on x86_64-linux;
- checked the launcher, desktop entry, AppStream metadata, system Syncthing path, and removal of the bundled Syncthing binary.

An interactive GUI smoke test is intentionally not claimed below: the available headless WSL/Xvfb environment stopped in WebKit at EGL display initialization.

Automation/AI disclosure: this package and pull request text were prepared with OpenAI Codex (GPT-5). The commits include matching `Assisted-by` trailers. This is submitted as a draft for responsible human review before it is marked ready.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/543250
base-commit: 09a68f413000df452712fa42a8ece46ba1b62793
