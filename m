From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mesh-llm: 0.80.0 -> 0.81.0, skippy-native-runtime: 0.80.0 -> 0.80.13
Date: Sat, 12 Dec 2026 08:51:55 +0000
Message-ID: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085155.5-kqR6bJepFJk1-MYy6UsfZCdyd8TFmTmXStFvdslo4@z>

Updates mesh-llm to 0.81.0 and skippy-native-runtime to 0.80.13. Skippy split out into Mesh-LLM/skippy, so skippy-native-runtime now builds from there (with llama.cpp b12843 and whisper.cpp for speech recognition) while mesh-llm gets its own source and cargoHash.

Release: https://github.com/Mesh-LLM/mesh-llm/releases/tag/v0.81.0

I dropped a bunch of old workarounds that aren't needed anymore: 4 skipped tests (including one fixed in Mesh-LLM/mesh-llm#3232), the xtask sub-build and exclude, 3 unused check inputs, and the `.deps/llama.cpp` test symlink. Kept `cacert` in `nativeCheckInputs` since a new loopback test panics without CA certs (tracking under Mesh-LLM/mesh-llm#2740), added `oniguruma` with `RUSTONIG_SYSTEM_LIBONIG` for `onig_sys`, and added `LLAMA_WORKDIR` plus `bashInteractive` for `package-native-runtime.sh` (it calls `compgen`). Also added `vulkan-tools` to `runtimePrograms` for the Vulkan backend because Skippy 0.80.13 rejects Vulkan when `vulkaninfo` isn't in PATH (fixed upstream in Mesh-LLM/skippy#461 after this pin).

Heads-up: 0.81.0 only accepts its own keys at the top of a `[[plugin]]` entry, so a hand-written `services.mesh-llm.settings.plugin` entry with `url` at the top stops the service from starting. Plugin options go under `settings` now.

Tested on x86_64-linux, aarch64-linux, and aarch64-darwin: mesh-llm 0.81.0, `client-ready`, `runtime-discovery` (cpu/vulkan/rocm/metal where supported), and `serve` (Linux) all pass. On x86_64-linux I also verified the NixOS VM test (`mesh-llm.tests.nixos`), CUDA (`mesh-llm.tests.runtime-cuda`), the Vulkan `vulkaninfo` wrapper with an empty PATH, and that both `update.sh` and `update-release.sh` reproduce the commit.

#581182, #583562, #582939, #583565 and #583566 are already reworked for the new layout and stacked on this one. I'll rebase them once it's merged.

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
