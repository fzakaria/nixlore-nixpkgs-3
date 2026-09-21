From: "asosnovsky" <asosnovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Mon, 21 Sep 2026 00:10:36 +0000
Message-ID: <565378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378
X-GitHub-Login: asosnovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921001036.wO8Q7YhEPU7dmfHze-mcBW57HslqsPpws_TXrDuITwc@z>

## Motivation

[DwarfStar](https://github.com/antirez/ds4) (`antirez/ds4`) is an actively developed, MIT-licensed, from-source local inference engine for DeepSeek V4 Flash/PRO and GLM. It has no tagged releases and today is only packaged outside nixpkgs via a [NUR package](https://github.com/nix-community/nur-combined) (CPU-only).

**I have been playing around with the project on my own framework desktop for a few months (since june), and been tweaking it on my own nix-setup since then https://github.com/asosnovsky/nixos-setup/commits/030241bd069525a648a540b1c6517ac02c689be6/pkgs/ds4 , figured since it's been working not bad I used some AI (it packaged itself up actually) to refactor the service and submittable to the official nixpkgs. Since I do use this all the time I can for sure maintain (since I already had).**

This PR adds the `ds4` package (CPU) with `ds4-rocm` / `ds4-cuda` variants, plus a `services.ds4` NixOS module that runs `ds4-server` as a systemd service.

## Package notes

- By-name package at `pkgs/by-name/ds/ds4/package.nix`, pinned to `main` @ `8db1d1d1` (`0-unstable-2026-09-16`; upstream has no releases). Auto-updates via `passthru.updateScript = unstableGitUpdater { branch = "main"; hardcodeZeroVersion = true; }`.
- Backend parameter (`backend = "cpu" | "rocm" | "cuda"`); variants follow the `ollama` pattern in `all-packages.nix`.
- Reproducible CPU builds: upstream's `-march=native` (`NATIVE_CPU_FLAG`) is overridden to baseline ISA; set `cpuTarget = "x86-64-v3"` (or `"native"`) to opt into a specific `-march`.
- `cudaArch` defaults to `head (cudaPackages.flags.realArches)` (same source `ollama`/`koboldcpp` use); `rocmArch` defaults to `gfx1151` (upstream's `strix-halo` target — `rocWMMA` rejects older targets such as `gfx900`); both overridable per GPU.
- CPU-runnable upstream tests run in `checkPhase`; the CPU build also gets an `installCheckPhase` smoke test (`ds4 --help`).
- `ds4-download-model` ships as a wrapped script (curl + optional `hf` from `huggingface-hub`/`hf-xet`, CA bundle via `cacert`).

## Service module

`nixos/modules/services/misc/ds4.nix`, modeled on `services.ollama`:
- `DynamicUser` by default (or explicit `user`/`group`), `StateDirectory = "ds4"`, `WorkingDirectory = /var/lib/ds4`;
- hardened unit — `ProtectSystem = "strict"`, `PrivateDevices = false` (acceleration devices must stay visible), `DeviceAllow` for NVIDIA/AMD/WSL devices, `SupplementaryGroups = [ "render" ]`, `MemoryDenyWriteExecute` (same set as ollama);
- options map 1:1 to `ds4-server` flags: `model`, `ctx`, `threads`, `batchSize`, `kvDiskDir`/`kvDiskSpaceMb`/`noKvOffload`, `gpuDeviceIds`, `cors`, `host`/`port`, `environment`, `openFirewall`, `autoStart`, `extraArgs`, `extraServiceConfig`.

## Things done

- Built on platform:
  - [x] x86_64-linux (CPU backend)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [Package tests] at `passthru.tests` — via `checkPhase`: `q4k-dot-test` 4/4, `mxfp4-dot-test` 4/4, `test_layer_pack`, `test_gpu_args`, `ds4-eval --self-test-extractors`
  - [ ] [NixOS tests] in [nixos/tests] — a light VM unit test is planned as a follow-up
- [ ] Ran `nixpkgs-review` on this PR — not applicable, new package with no dependents
- [x] Tested basic functionality of all binary files, usually in `./result/bin/` — `ds4 --help` on the CPU build; `ds4-eval` exercised by the checkPhase
- Nixpkgs Release Notes
  - [ ] Package update: not applicable (new package, not notable)
- NixOS Release Notes
  - [ ] Module addition: not applicable (new opt-in module, not notable)
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs
- [x] Follows the [automation/AI policy] — see disclosure below

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565378
base-commit: aa540b6403aded4866848a3d70228378a1bc4131
