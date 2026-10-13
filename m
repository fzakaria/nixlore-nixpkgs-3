From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: remove unused libgcrypt dependency
Date: Tue, 13 Oct 2026 18:35:04 +0000
Message-ID: <573710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573710
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261013183504.btBsjKcYq8acIdExs8MCppIeaYTLgzI4f0BDWv_bZj0@z>

The libgcrypt library is nolonger used in chromium.
The dependency was introduced in 2010 here: https://github.com/NixOS/nixpkgs/commit/ac26c3bee16b04be802205ea52f511fe08b4bc79
And declared as needed for CUPS 2012 here: https://github.com/NixOS/nixpkgs/commit/d8e95364988768d21dfe443eb71668873a4be4c7

There is also this issue confirming that it is nolonger used: https://issues.chromium.org/issues/40090583

CUPS also doesn't use/need libgcrypt since 2017: https://github.com/OpenPrinting/cups/commit/0728c89bcf3d3f32f588aaa645eac3cfbc7e02e2

The chromium source code currently has two mentions of libgcrypt, one via `third_party/libxslt`, which we override with our own version in https://github.com/NixOS/nixpkgs/blob/9b3da2f0e7e0e96d3fe0f17bff26a8cbc9e8fa11/pkgs/applications/networking/browsers/chromium/common.nix#L174

The other mention is in `third_party/ffmpg`, which seems okay, as we also don't have the libcrypt dependency in our ffmpeg package.

Let me know what you guys think! @emilylange @networkException

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573710
base-commit: 8a531a8aa7b87d9ccdfc4a18c46f43c6bc59f598
