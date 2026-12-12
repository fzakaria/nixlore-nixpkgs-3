From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mesh-llm: 0.80.0 -> 0.81.0, skippy-native-runtime: 0.80.0 -> 0.80.13
Date: Sat, 12 Dec 2026 08:51:55 +0000
Message-ID: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212085155.JbWKl5EThpX5DeO95M95hqOi1lfsF4fpLTku06EZrho@z>

Updates mesh-llm to 0.81.0 and its native runtime to Skippy 0.80.13. Skippy has moved out of the mesh-llm monorepo into its own repo, Mesh-LLM/skippy, so the two packages no longer share a source. mesh-llm 0.81.0 takes the Skippy crates from crates.io at `=0.80.13`, and the runtime builds from Mesh-LLM/skippy at v0.80.13. Skippy now also builds whisper.cpp into libllama for speech recognition (upstream turns this on by default) and moves llama.cpp from b12340 to b12843. mesh-llm gains a new dependency on oniguruma.

Release: https://github.com/Mesh-LLM/mesh-llm/releases/tag/v0.81.0

Packaging:
- skippy-native-runtime: source from Mesh-LLM/skippy, version follows Skippy, fetches whisper.cpp. The xtask automation sub-build is gone because upstream's packaging uses Python stdlib scripts now. Upstream's archive is skipped with `SKIPPY_NATIVE_RUNTIME_ARCHIVE=0` instead of being deleted.
- mesh-llm: its own src and cargoHash, changelog points at mesh-llm.
- `update.sh` reads the Skippy pin from mesh-llm's `scripts/skippy-pin.sh`. `update-release.sh` reads the llama.cpp and whisper.cpp pins from Skippy.

Skippy renamed its runtime variables from `MESH_LLM_*` to `SKIPPY_*`. mesh-llm still reads `MESH_LLM_NATIVE_RUNTIME_BUNDLE_DIR`, and every variable the NixOS module sets still exists, so the module needs no changes.

Workarounds dropped (10):
- 4 test skips: `inspect_local_gguf_does_not_prepare_download_caches` (the crate left the workspace), `deadline_cancellation_and_normal_exit_clean_only_owned_tree` and darwin `macos_group_membership_inspects_setuid_member_without_eperm` (both tests are gone), and darwin `a_replaced_file_keeps_its_acl_on_macos` (upstream fixed it in Mesh-LLM/mesh-llm#3232, part of 0.81.0)
- `--exclude xtask`
- curl, gitMinimal and python3 in nativeCheckInputs, plus `patchShebangs scripts`: no test uses them anymore
- the `.deps/llama.cpp` symlink for the skippy-quantize tests (that crate moved out)
- the xtask build for the runtime (`passthru.automation`) and its `doCheck = false`

Workarounds kept:
- `logs_events_sends_semantic_replay_and_fans_out_live_updates` skip: its 2 s SSE timeout fails on busy builders
- darwin: `a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos` (needs /bin/chmod and /bin/ls, tracking: Mesh-LLM/mesh-llm#2740) and the `a_running_process_keeps_its_identity_...` skip, which only fails on the darwin builder
- darwin sandboxProfile (ICU for iroh, chmod/ls)
- llama.cpp ARM variant patches: upstream: ggml-org/llama.cpp#26103 is still open, and both patches still apply on b12843
- removing `.cargo/config.toml` (sccache and linker drivers), `PROTOC`, `CARGO_PROFILE_DEV_DEBUG=0`
- cacert in nativeCheckInputs: a new mesh-llm test, `failed_runtime_result_reports_a_nonzero_exit`, builds a `reqwest::Client` for a loopback POST, and reqwest 0.13.5 panics when no CA certificates are loaded. Local clients shouldn't need a CA bundle; tracking: Mesh-LLM/mesh-llm#2740

New:
- oniguruma with `RUSTONIG_SYSTEM_LIBONIG`: 0.81.0 pulls in tokenizers, which depends on onig_sys. On Linux, onig_sys silently built its vendored copy. On aarch64-darwin `RUSTONIG_SYSTEM_LIBONIG` is already set, so the build looked for oniguruma.pc, didn't find it and failed. Now every platform uses nixpkgs' oniguruma.
- `LLAMA_WORKDIR` pointing at the llama.cpp source: `package-native-runtime.sh` copies llama.cpp's LICENSE from `.deps/llama.cpp` unless this override is set.
- bashInteractive for `package-native-runtime.sh`: the script calls `compgen` (only for the AMD license note in the ROCm README), and stdenv's non-interactive bash doesn't have it, so the script failed silently. I'll raise it upstream.

Verification:
- skippy-native-runtime (cpu) on x86_64-linux: bundle manifest schema 2, release_version 0.80.13, skippy_abi 0.1.91, rank 1000. libllama exports 137 `whisper_` and 12 `skippy_asr` symbols.
- With `--no-fail-fast` on an earlier head, x86_64-linux and aarch64-linux each passed all 159 test binaries with no other failures. That run is also where aarch64-darwin hit the onig_sys failure.
- Final head:
  - x86_64-linux (run 48942184584): mesh-llm 0.81.0, runtime-discovery cpu + vulkan + rocm, client-ready, serve. The first attempt lost its runner, and the rerun passed.
  - aarch64-linux (run 48942186908): mesh-llm 0.81.0, runtime-discovery cpu + vulkan, client-ready, serve
  - aarch64-darwin (run 48942189295): mesh-llm 0.81.0, runtime-discovery metal, client-ready

The open stacked PRs #581182 (skippy), #583562 (skippy-tools) and #582939 (ffi/nodejs/python) were built on the old monorepo layout. I've reworked them on top of this one.

## Transparency

Written with assistance from Claude Code (claude-opus-5-5); reviewed, understood, and tested, with `Assisted-by:` trailers on commits.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/601200
base-commit: e353c1182a03116ab466431d643f0b197fb34e94
