From: "faetalize" <faetalize@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] waytator: 1.6.0 -> 1.8.0, only English OCR data; waytator-minimal: init at 1.8.0
Date: Mon, 30 Nov 2026 20:24:04 +0000
Message-ID: <595779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595779
X-GitHub-Login: faetalize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130202404.Vrkw3HC5l6-J2DpBSEK12on0t98tMDks2_K3ssJLrso@z>

changelog: https://github.com/faetalize/waytator/releases/tag/v1.8.0

i'm the upstream maintainer.

- needs libva since 1.7.0
- waytator only ever runs tesseract in english (no `-l`), so shipping every language was ~1 GiB of dead weight. ocr now adds ~37 MiB
- waytator-minimal is waytator without ocr, so `nix run nixpkgs#waytator-minimal` works without an override or a rebuild

cc @74k1 @reo101

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595779
base-commit: 889c50ba69d4df01037cf01e848835f5316fc6a6
