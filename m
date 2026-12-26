From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome-remote-desktop: add autoAddDriverRunpath for NVENC/CUDA
Date: Sat, 26 Dec 2026 08:54:10 +0000
Message-ID: <607553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607553
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-remote-desktop` already builds with `nv-codec-headers-11` for hardware-accelerated RDP H.264/AVC encoding via CUDA/NVENC, loading `libcuda.so.1` and `libnvidia-encode.so.1` at runtime via `dlopen()`.

On NixOS, proprietary NVIDIA driver libraries live in `/run/opengl-driver/lib`, which is not currently in `gnome-remote-desktop-daemon`'s `RUNPATH`. As a result, `gnome-remote-desktop-daemon` fails at runtime with:

```text
gnome-remote-desktop-daemon: Cannot load libnvidia-encode.so.1
```

and falls back to software encoding.

Adding `autoAddDriverRunpath` to `nativeBuildInputs` prepends `/run/opengl-driver/lib` (or `/run/opengl-driver-32/lib` on `i686`) to the ELF `RUNPATH` of the installed binaries (including `libexec/.gnome-remote-desktop-daemon-wrapped`), matching other packages in nixpkgs that `dlopen()` CUDA/NVENC (e.g. `obs-studio`).

### Impact on non-NVIDIA and headless systems

- `gnome-remote-desktop` is Linux-only (`meta.platforms = lib.platforms.linux`).
- Adds no build-time or runtime dependency on NVIDIA drivers or CUDA (closure unchanged).
- On headless/non-GPU systems or non-NixOS hosts where `/run/opengl-driver/lib` does not exist, the dynamic linker ignores the missing `RUNPATH` entry.
- On AMD/Intel (Mesa) systems, `/run/opengl-driver/lib` does not provide `libnvidia-encode.so.1`/`libcuda.so.1`, so `dlopen()` fails gracefully and `gnome-remote-desktop` continues using its existing VA-API / software fallback path.

### Verification

- Built `gnome-remote-desktop` on `x86_64-linux` and verified `/run/opengl-driver/lib` is prepended to `RUNPATH` of `libexec/.gnome-remote-desktop-daemon-wrapped` via `readelf -d`.
- Verified runtime behavior on NixOS (`x86_64-linux` with NVIDIA driver): `gnome-remote-desktop-daemon` initializes CUDA/NVENC (`[HWAccel.CUDA] Initialization of CUDA was successful`) instead of failing to load `libnvidia-encode.so.1`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy] (PR investigation and drafting were AI-assisted; build and runtime behavior were verified directly).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
[nixos/tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/607553
base-commit: a0be47a3a2cc692f58a653e18ff5562a7304fede
