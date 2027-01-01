From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.rtl88x2bu: 0-unstable-2026-12-04 -> 0-unstable-2026-12-31
Date: Fri, 01 Jan 2027 09:03:33 +0000
Message-ID: <610084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610084
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101090333.wHzhf5strsHHnOpurV7jaHz6CYwMwJ8InNgmm035Sns@z>

Update `linuxPackages.rtl88x2bu` to the latest upstream commit.

Upstream change (https://github.com/RinCat/RTL88x2BU-Linux-Driver/compare/dbbd779cd59bcb65c2dd8e88182de810d27be1fd...3575fc412fdde42124169e00821f6bc1b1118eab):

- `3575fc4` Linux 7.4 compat: key_type. The cfg80211 key callbacks (`add_key`, `get_key`, `del_key`) get `enum nl80211_key_type` instead of `bool pairwise` on Linux 7.4 and later. The new code is guarded by `KERNEL_VERSION(7, 4, 0)`, so builds for older kernels are not changed.

On master, `linuxPackages_latest.rtl88x2bu` (Linux 7.4) fails to build (`incompatible pointer type` for the cfg80211 key callbacks). This update fixes it.

AI use: this update was prepared with Claude Code (claude-opus-5-5) and reviewed by me. Tested on x86_64-linux only.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`. (kernel module: `.ko` present, `modinfo` checked)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/610084
base-commit: b8697b4fbc2b6ef0a9d02a6911be2b4eea5c4763
