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
Message-ID: <20261226085410.W1k-zfA7GzIPRdAxAMsIvOKw6JqNZ7fF8o8ARCl_whI@z>

I observed no NVENC when using RDP on GNOME (`gnome-remote-desktop-daemon: Cannot load libnvidia-encode.so.1`), because the NVIDIA driver libraries in `/run/opengl-driver/lib` could not be located. Adding `autoAddDriverRunpath` to `nativeBuildInputs` lets `gnome-remote-desktop` discover them at runtime.

```console
$ nix-build -A gnome-remote-desktop
/nix/store/ghr497yh2zchi3f9phrrm7863m4sc36s-gnome-remote-desktop-51.0
$ patchelf --print-rpath ./result/libexec/.gnome-remote-desktop-daemon-wrapped | tr ':' '\n' | head -n 5
/run/opengl-driver/lib
/nix/store/qkhfkqd718l4xsikhsign59fcqhk11aa-glib-2.90.1/lib
/nix/store/akj00wfdfk1468m6g9xgp5hkrhp9nwd2-cairo-1.18.6/lib
/nix/store/wll215xk01rhhdjbr9fj5ar3ca9c5p1m-freerdp-3.34.2/lib
/nix/store/xjr6lzlph7sajfhkwba7hjg4adxppphw-fdk-aac-3.0.0/lib
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
base-commit: d4a237162075e31ab9e9de38d6f2f043d41ff51a
