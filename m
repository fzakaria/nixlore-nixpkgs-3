From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] openvino*: 2026.4.0 -> 2026.5.1
Date: Sat, 19 Dec 2026 09:47:47 +0000
Message-ID: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219094747.gBiAI05IUzyR3XjArxk1nAF2PcTNvS08oSOucrI9mA8@z>

https://github.com/openvinotoolkit/openvino/releases/tag/2026.5.1
https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.5.1.0
https://github.com/openvinotoolkit/openvino.genai/releases/tag/2026.5.1.0

- Drops `gcc-16-fix.patch`, included upstream.
- Rebases the tokenizers patch.
- Replaces the `hasPrefix` assertions with `nixpkgs-update: no auto update` markers, as in #590603.

Closes #564046. Supersedes #589326 and #590603 (without its ai-edge-litert bump).

Tested on Arrow Lake (Core Ultra 7 270K Plus): openvino-genai 2026.5.1.0 transcribes speech with Qwen3-ASR-1.7B on CPU; ai-edge-litert 2.1.6 imports and links against the new libopenvino.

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
base-commit: 92ffeac9a0b90dfa312e7d57de339dd396c0f14b
