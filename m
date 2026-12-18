From: "minimal" <minimal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] babashka-unwrapped: 1.13.229 -> 1.13.232
Date: Fri, 18 Dec 2026 16:02:54 +0000
Message-ID: <604267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604267
X-GitHub-Login: minimal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218160254.E4-r7R-SwmexovhSzQ-6fCCK3m7L1KF3rzBBmBDsGbc@z>

This updates babashka to the latest version and fixes the update script so automatic updates work again.

update script error log: https://nixpkgs-update-logs.nixos.org/babashka-unwrapped/2026-12-18.log
changelog: https://github.com/babashka/babashka/blob/v1.13.232/CHANGELOG.md

The update script was failing because of a libarchive 3.8.10 regression causing zip from pipe to fail.
libarchive issue: https://github.com/libarchive/libarchive/issues/3639
Since 3.8.11 is not in nixpkgs yet, change to downloading and extracting separately without a pipe.

Pi (DeepSeek V4.1 Flash 1214) was used to diagnose the issue, draft the patch and test. I also ran the update commands manually to test and reviewed the code.

Tested by running
```
> nix-shell maintainers/scripts/update.nix --argstr package babashka-unwrapped --arg skip-prompt true
NIX_PATH="nixpkgs=$PWD" NIX_CONFIG='keep-build-log = false' \
        nix-build --no-out-link -A babashka
/nix/store/i0865haniv2ljlsl5h957b5sjsd46r8w-babashka-1.13.232

> /nix/store/i0865haniv2ljlsl5h957b5sjsd46r8w-babashka-1.13.232/bin/bb --version
babashka v1.13.232
```
And tried it with my personal bb files.

Edit:
I have also now built and tested it on MacOS aarch64-darwin

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604267
base-commit: d510c96839bc8b6c71501af03eb117003a057cc2
