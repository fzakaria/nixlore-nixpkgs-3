From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] openvino*: 2026.4.0 -> 2026.5.1, onnxruntime: fix OpenVINO 2026.5 tests
Date: Sat, 19 Dec 2026 09:47:47 +0000
Message-ID: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219094747.caYG69zJdXfR_DcAQRu5-T8N9nOEURZcVbs192HPLyo@z>

https://github.com/openvinotoolkit/openvino/releases/tag/2026.5.1
https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.5.1.0
https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.5.1.0

- Drops `gcc-16-fix.patch`, included upstream, and rebases the tokenizers patch.
- Replaces the `hasPrefix` assertions with `nixpkgs-update: no auto update` markers, as in #590603.
- Backports openvinotoolkit/openvino#39798, patches onnxruntime's OpenVINO provider (microsoft/onnxruntime#34725), and skips one BitShift test via `GTEST_FILTER` (openvinotoolkit/openvino#41343) so the onnxruntime tests blocking #589326 and #590603 pass.

Closes #564046. Supersedes #589326 and #590603 (without its ai-edge-litert bump).

Tested on Arrow Lake: openvino-genai transcribes speech with Qwen3-ASR-1.7B on CPU.

AI assistance: prepared with an AI coding agent (DeepSeek Harness).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604585
base-commit: 46c732d84ad7a5f06b032de322170ae761b0f37a
