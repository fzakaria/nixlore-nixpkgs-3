From: "yankedi" <yankedi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arachne: init at 0.4.0
Date: Thu, 24 Dec 2026 02:26:48 +0000
Message-ID: <606404.c8017567365@nixpkgs.nixlore.dev>
In-Reply-To: <606404@nixpkgs.nixlore.dev>
References: <606404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606404#issuecomment-8017567365
X-GitHub-Login: yankedi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated branch (`4308209b0b9f`, amended over `f1810e8ff7d9`) with the following improvements and review-feedback documentation:

- Extracted staging logic into `pkgs/by-name/ar/arachne/stage.mjs`: reuses upstream `bundleWorkbench`/`stagePackages` and `stage-release-demo` at a fixed epoch, writes deterministic `build-info.json` (`$out`-derived UUIDv5 `buildId`, `updateKey = null`), and rasterizes `menu-icons.json` with `librsvg` (`rsvg-convert`) instead of writing an empty `{}` or requiring `sharp`.
- Fixed duplicate Linux native menu bar in Electron while keeping application menu accelerators and avoiding `Alt` pop-up conflicts (`autoHideMenuBar = false`).
- Documented key packaging decisions inline per `pkgs/README.md`: why `stdenv.mkDerivation` + `cargoSetupHook` + `npmConfigHook` is used instead of `buildRustPackage`/`buildNpmPackage`, pinned Node 24 / Electron 45 / `wasm-bindgen-cli_0_2_130`, `freetype-sys` system linking, dual Cargo workspaces (`ocr-wasm`), dev-profile test rationale (Cargo #6313), skipped `checkPhase` suites, prebuilt WASM inventory, Wayland/IME flags, and `playwright-driver` wrapper requirements.
- Local verification on `4308209b0b9f`:
  - `git diff --check master..HEAD`: clean
  - `nix-instantiate --parse` (`package.nix`, `maintainer-list.nix`): passed with zero warnings
  - `treefmt --ci` (`ci/treefmt.nix`: `keep-sorted`, `editorconfig-checker`, `nixf-diagnose`, `nixfmt`): passed (`0 changed`)
  - `eval` (`allowAliases = false`): `x86_64-linux` OK, `aarch64-linux` OK, `aarch64-darwin` cleanly marked unavailable
  - `nix-build -A arachne` (`x86_64-linux`, `allowAliases = false`): passed (`/nix/store/4aansr6k95fcdqlrq3lx5qv4c181c4g2-arachne-0.4.0`)
  - `./ci/nixpkgs-vet.sh master` (merged against `32d3ff2b806d`): `Validated successfully`
  - `aarch64-linux` build previously verified in QEMU VM (checked in PR checklist)

（已将最新重构与注释说明提交并强制推送更新 PR，并完成了上述本地 CI 检查；`aarch64-linux` 此前已通过 QEMU 虚拟机验证编译。）
