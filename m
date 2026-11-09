From: "juanqp07" <juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/21] nori, nori-cli: init at 1.3.5
Date: Mon, 09 Nov 2026 19:16:50 +0000
Message-ID: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191650.RkWSGRRIs3RIVvZ9c8ETUyT1FiAezxRhwBW5xB8KRNU@z>

Adds two packages for [[Nori](https://github.com/norifm/nori)](https://github.com/norifm/nori), a music player for Navidrome, Subsonic-compatible servers, YouTube Music, SoundCloud and local files.

Both packages target upstream **v1.3.5** and are built from the upstream Rust workspace using `rustPlatform.buildRustPackage`.

### Packages

- **`nori`**: Desktop application, built from the `nori-desktop` Cargo workspace package. It uses a pinned prebuilt Skia v0.157.0 binary archive for x86_64 Linux, avoiding the need to compile Skia from source. GTK3, WebKitGTK 4.1 and the other runtime dependencies are declared explicitly. The package installs its desktop entry, AppStream metadata and icon.
- **`nori-cli`**: Terminal client, built from the `nori-cli` Cargo workspace package. It is compiled from source and does not rely on an upstream release binary or an FHS environment.

### Packaging details

- Upstream source pinned to v1.3.5.
- Cargo dependencies locked through `Cargo.lock`.
- Required UniFFI Git dependency hash pinned.
- Native dependencies declared through Nixpkgs.
- Both packages include installation checks.
- Supported platform: `x86_64-linux`.
- The desktop package uses a prebuilt Skia archive and declares `binaryNativeCode` source provenance.

### Checks

Both packages disable the upstream Cargo test phase (`doCheck = false`) for now.

Nix installation checks are enabled:

- `nori-cli`: checks the `--help` output.
- `nori`: checks the `--help` output and validates the installed desktop file.

The package-specific build results will be reported by OfBorg. The regular GitHub Actions checks have already passed parsing, nixpkgs-vet and evaluation, but those checks do not independently build these two package derivations.

I'm adding myself (`juanqp07`) to the maintainer list and intend to maintain both packages.

**AI disclosure:** ChatGPT (OpenAI GPT-6) assisted with the package expressions. I reviewed the resulting changes and will take responsibility for addressing review feedback.

## Things done

- Built on platform:

  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin

- Tested, as applicable:

  - [ ] Basic functionality of all binary files.
  - [ ] Ran nixpkgs-review on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)](https://github.com/Mic92/nixpkgs-review#usage).
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and core functionality.

- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

- [x] Follows the [[automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585652
base-commit: a7c2154d870124554730f7aa94ae4ffe0cd0a0a3
