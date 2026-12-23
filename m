From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] d2: fix /bin/sleep reference on `linux`
Date: Wed, 23 Dec 2026 09:54:05 +0000
Message-ID: <606335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606335
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223095405.mmU5JPPCLj5dL1QcO7UyRnDUHq6gzoYzI-DnjtfrTRE@z>

Without the change the build fails as https://hydra.nixos.org/log/96vclkzrn997nwq2g4k5k43js3spsy3l-d2-0.12.0.drv:
```
--- FAIL: TestVideoEncoderFailuresPreserveDestination (0.01s)
    --- FAIL: TestVideoEncoderFailuresPreserveDestination/render_failure (0.00s)
        video_encoder_test.go:124: written false, error write |1: broken pipe
            FFmpeg (libx264): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationrender_failure4264563653/001/ffmpeg: exec: line 2: /bin/sleep: not found
    --- FAIL: TestVideoEncoderFailuresPreserveDestination/canceled (0.00s)
        video_encoder_test.go:124: written false, error write |1: broken pipe
            FFmpeg (libvpx-vp9): exit status 127: /build/TestVideoEncoderFailuresPreserveDestinationcanceled175186101/001/ffmpeg: exec: line 2: /bin/sleep: not found
```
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/606335
base-commit: 6ef5325804596da403e1a94f78803eec6d54c935
