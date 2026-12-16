From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] androidndkPkgs: fix compilation with NDK r30
Date: Wed, 16 Dec 2026 13:25:18 +0000
Message-ID: <603199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603199
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216132518.37k2JRBQX_4byjgoVnyMrZpGt397c5U4MHMaCj0h4iA@z>

With NDK r30, the prebuilt Android toolchain cannot compile any code that uses sysroot headers, which is the default since #590878. E.g., `pkgsCross.aarch64-android-prebuilt.hello` fails in `./configure` with `C preprocessor "/lib/cpp" fails sanity check`. The actual error is in `config.log`:
```
sysroot/usr/include/sys/cdefs.h:365:2: error: Unversioned target triples are not supported!
```
The header raises it when `__ANDROID_MIN_SDK_VERSION__` is undefined. `clang` defines that macro only when the target triple carries an API level, such as `aarch64-linux-android37`. The NDK wrapper passes `-target aarch64-linux-android` without one, so the first commit appends `androidSdkVersion` to it.

With a versioned triple, `clang` also defines `__ANDROID_API__` itself. The NDK wrapper and cc-wrapper both add `-D__ANDROID_API__`, which now triggers a `-Wmacro-redefined` warning on every compile. The second commit drops the flag for the prebuilt toolchain. I left the source-built Android toolchain (`pkgsCross.aarch64-android`) unchanged. Building `hello` with it already fails on master in `compiler-rt` (#431477), so I could not test the change there.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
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
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603199
base-commit: 4050be55ab9c4cecbdb2cfa7c216a963e252056b
