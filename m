From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver: limit the duration of Tesseract runs in wait_for_text
Date: Wed, 30 Dec 2026 19:29:38 +0000
Message-ID: <609542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609542
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230192938.lDg8x7jwtJW9VluNx-K-OoOhLMco84-mp2CxJqjWH3A@z>

Closes #302965. #551321 was an earlier, larger attempt.

On some screens, Tesseract runs for many minutes (tesseract-ocr/tesseract#4430). `wait_for_text` checks its timeout only between OCR attempts, so nothing interrupts such a run.

`wait_for_text` runs Tesseract on three variants of each screenshot. This PR stops a run that takes longer than a third of the timeout. The variants that finish in time are still searched, and the log reports how many did not.

For example, one slow variant made a call with `timeout=60` in `nixosTests.freetube.xorg` take 240 seconds on my machine. It now takes 23 seconds, because the text is found in another variant.

A third of a short timeout may not be enough for Tesseract, so tests with short timeouts can now fail. I raised the timeout from 1 to 30 seconds in the `drawterm` test and from 10 to 60 seconds in the two `syncthing` tests.

`wait_for_text` can still take up to about three times its timeout, since an attempt can start just before the timeout and `retry` always makes one more afterwards.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/609542
base-commit: d6180f73212e4d98dadf8fe889aa96fa2fda8011
