From: "MinzeKoi" <MinzeKoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arcmd: init at 0.9.5
Date: Thu, 24 Dec 2026 05:04:40 +0000
Message-ID: <606779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606779
X-GitHub-Login: MinzeKoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224050440.nqEFZSyKKoKX34QbKT56Ocs6eG4Gf4SulBlmN93QZXU@z>

- Package: `arcmd` (`0.9.5`)
- Homepage: https://arcmd.wl.do
- Source: https://github.com/Ciao1019/ArcMD/releases/tag/v0.9.5
- Commits: `maintainers: add MinzeKoi`, `arcmd: init at 0.9.5`
- Local checks: `nix-build -A arcmd` (`versionCheckHook`, `--version`, `--help`), `nix fmt -- --ci`, `./ci/nixpkgs-vet.sh master`
- AI disclosure: `Assisted-by: Antigravity(Gemini Neon + Gemini Helium)` 

### Notes for reviewers
- **`libexec/arcmd` wrapper**: Keeps the executable basename as `arcmd` instead of `.arcmd-wrapped`, because `mygo` passes `filepath.Base(os.Executable())` to `g_set_prgname` (Wayland `app_id`).
- **`fontconfig-system-fonts.patch`**: Upstream scans hardcoded FHS paths like `/usr/share/fonts` for PDF export, which do not exist on NixOS. The patch queries `fc-list` (with `:lang=zh` fallback for CJK fonts not in upstream's filename allowlist) and avoids picking `Thin`/`ExtraLight` weights. Reported upstream in https://github.com/Ciao1019/ArcMD/issues/508.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/606779
base-commit: 4b3aff9ab82f52acf7ab6a8646eca7f891175050
