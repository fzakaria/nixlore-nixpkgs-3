From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] mesh-llm: 0.80.0 -> 0.81.0, skippy-native-runtime: 0.80.0 -> 0.80.13
Date: Sat, 12 Dec 2026 08:51:55 +0000
Message-ID: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085155.aPJ2ijOpQEV2L3SnqyLu5OmSR8L4W2-k_Ay5KwWKFI8@z>

Skippy moved out of mesh-llm into Mesh-LLM/skippy, so the runtime builds from there now and mesh-llm has its own src. Skippy bumps llama.cpp to b12843 and adds whisper.cpp for speech recognition, so the runtime is a bit bigger.

Release: https://github.com/Mesh-LLM/mesh-llm/releases/tag/v0.81.0

New: oniguruma (tokenizers needs it, darwin failed without it), and vulkan-tools for the Vulkan runtime. Skippy rejects Vulkan without `vulkaninfo` on PATH, which was already broken on master. Mesh-LLM/skippy#461 sorts that upstream and is in Skippy 0.80.18, but mesh-llm 0.81.0 still pins 0.80.13.

Dropped all 7 test skips, the xtask bits, curl/git/python3 from check inputs and the llama.cpp symlink. Kept cacert (reqwest panics without CA certs, tracking: Mesh-LLM/mesh-llm#2740) and the llama.cpp ARM patches (ggml-org/llama.cpp#26103 still open).

Built and tested on x86_64-linux (incl. CUDA, ROCm, Vulkan and the NixOS test), aarch64-linux and aarch64-darwin. Both update scripts reproduce the commit exactly.

The stacked PRs #581182, #583562, #582939, #583565 and #583566 are already reworked for the new layout, I'll rebase them after this one.

## Transparency

Written with assistance from Claude Code (claude-opus-5-5); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601200
base-commit: e353c1182a03116ab466431d643f0b197fb34e94
