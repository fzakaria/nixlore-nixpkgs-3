From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.onnxruntime: link MIGraphX provider when rocmSupport is enabled
Date: Sat, 19 Dec 2026 23:13:55 +0000
Message-ID: <604846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604846
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

When `onnxruntime` is built with `rocmSupport = true` (e.g. `pkgsRocm.onnxruntime`), CMake builds `libonnxruntime_providers_migraphx.so` into `$out/lib` and `onnxruntime_pybind11_state.so` advertises `MIGraphXExecutionProvider` in `onnxruntime.get_available_providers()`. However, `setup.py bdist_wheel` omits `libonnxruntime_providers_migraphx.so` unless `--use_migraphx` is passed (which also renames the wheel metadata to `onnxruntime-migraphx`).

As a result, every Python consumer of `pkgsRocm.python3Packages.onnxruntime` (such as `pkgsRocm.immich-ml`) fails at runtime with `ENOENT` when loading `onnxruntime/capi/libonnxruntime_providers_migraphx.so` — both from ONNX Runtime's own `ProviderLibrary::Get()` and from `immich_ml/sessions/ort.py:_amd_gpu()`.

### Changes

- Expose `rocmSupport` in `onnxruntime.passthru` (no change to the C++ `onnxruntime` derivation hash).
- In `pkgs/development/python-modules/onnxruntime/default.nix`, symlink `${onnxruntime}/lib/libonnxruntime_providers_migraphx.so` into `$out/${python.sitePackages}/onnxruntime/capi/libonnxruntime_providers_migraphx.so` during `postFixup` when `onnxruntime.passthru.rocmSupport` is enabled (`onnxruntime` is already in `buildInputs` to retain the runtime reference).
- Verify in `postInstallCheck` (on ROCm builds, excluding `aarch64-linux` which skips Python import checks) that `MIGraphXExecutionProvider` is advertised and `libonnxruntime_providers_migraphx.so` loads cleanly via `ctypes.CDLL`.

*AI disclosure: An AI coding assistant helped investigate the missing provider library, draft the patch, and prepare this PR; all changes and runtime checks were verified on a live RX 7900 XTX (`gfx1100`) system.*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/604846
base-commit: 529f882dcb1f5590041b6ff5c123d22377d4144d
