From: "MinzeKoi" <MinzeKoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] arcmd: init at 1.0.4
Date: Thu, 24 Dec 2026 05:04:40 +0000
Message-ID: <606779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606779
X-GitHub-Login: MinzeKoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224050440.xhoALfeeX96RukK8XOjTa7QFI1wotfiy_-DZ3aXz0sw@z>

- Package: `arcmd` (`1.0.4`)
- Homepage: https://arcmd.wl.do
- Source: https://github.com/Ciao1019/ArcMD/releases/tag/v1.0.4
- Commits: `maintainers: add MinzeKoi`, `arcmd: init at 1.0.4`
- Local checks: `nix-build -A arcmd` (`checkPhase`, `versionCheckHook`, `--version`, `--help`), `arcmd export` CJK vector PDF check (75/75 non-space Type 3 glyphs have vector outlines), `nixfmt --check pkgs/by-name/ar/arcmd/package.nix`, `nix-build ci -A nixpkgs-vet` (against `origin/master`)
- AI disclosure: `Assisted-by: Antigravity (Gemini Neon + Gemini Helium)`

### Notes for reviewers
- **`libexec/arcmd` wrapper**: Keeps the executable basename as `arcmd` instead of `.arcmd-wrapped`, because `mygo` (`v1.0.0-beta.15`) passes `filepath.Base(os.Executable())` to `g_set_prgname` (Wayland `app_id`).
- **Removed `fontconfig-system-fonts.patch`**: Upstream fixed https://github.com/Ciao1019/ArcMD/issues/508 in `v1.0.4` (https://github.com/Ciao1019/ArcMD/pull/528 for Source Han/MiSans recognition and weight ranking, and https://github.com/Ciao1019/ArcMD/pull/542 for Linux fontconfig/`XDG_DATA_DIRS` directory scanning with symlink following via `fontlib.SystemDirs()`).
  - Caveat noted in upstream #542: variable Noto CJK (`NotoSansCJK-VF.otf.ttc`, the default in `noto-fonts-cjk-sans`) is discovered but cannot yet be parsed by `golang.org/x/image/font/sfnt`; static CJK fonts (e.g. `source-han-sans`, `misans`, or `noto-fonts-cjk-sans.override { static = true; }`) work out of the box.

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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606779
base-commit: bbbbc5f71a79d79deebf4f1e4e6936e82496aafe
