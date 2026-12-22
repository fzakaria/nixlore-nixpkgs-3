From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zig.fetchDeps: fix fetching in Darwin sandbox
Date: Tue, 22 Dec 2026 15:27:28 +0000
Message-ID: <606006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606006
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222152728.Gs-UqIXFd7IMuZ2EzasbKZeOI0TcwBhnTu-4tmN59Uw@z>

When I switched to `zig.fetchDeps` in https://github.com/NixOS/nixpkgs/pull/604323 I noticed it didn't work in the Darwin sandbox. Sadly [Zig has hardcoded the keychain paths](https://codeberg.org/ziglang/zig/src/commit/93ba569b86e0ca312a836493a37069822ee672f9/lib/std/crypto/Certificate/Bundle/macos.zig#L16-L17) and parses them manually so we need to use `libredirect` and transform `cacert` to a format that Zig will parse correctly.

I am looking for feedback about the `cacert` script. Should it be placed here? Or maybe I should move the script with `fetcher.nix` into a folder? Let me know. I hope no one else needs this script so I wouldn't put it in its own package (it's only made to satisfy the Zig stdlib parser).

I also added `passthru.tests` of popular Zig packages but it's very clunky to execute them. Open to suggestions.
```sh
nix-build --option sandbox true -E '((import ./. {}).zig.fetchDeps { pname = "test"; version = "0"; }).tests' --check
```

Here's a list of all the `zig.fetchDeps` derivations that I tested on my `aarch64-darwin` machine and `aarch64-linux` VM:
```
anyzig.zigDeps
anyzls.zigDeps
bold.zigDeps
cubyz.zigDeps
fast-cli-zig.zigDeps
flow-control.zigDeps
gameconf.zigDeps
herdr.zigDeps
herdr-core.zigDeps
herdr-desktop.zigDeps
lsr.zigDeps
ly.zigDeps
minizign.zigDeps
ncdu.zigDeps
odiff.zigDeps
oxwm.zigDeps
rhine.zigDeps
rill.zigDeps
river.zigDeps
river-channel.zigDeps
superhtml.zigDeps
zf.zigDeps
zig-zlint.zigDeps
zigfetch.zigDeps
ziggity.zigDeps
zmx.zigDeps
ztags.zigDeps
zls_0_14.zigDeps
zls_0_15.zigDeps
zls_0_16.zigDeps
zls_0_17.zigDeps
```

Each of them tested with following command:
```sh
nix-build --option sandbox true -A ztags.zigDeps --check
```

To test the cubyz libs I ran this:
```sh
nix-build --option sandbox true -E 'with import ./. {}; (callPackage ./pkgs/by-name/cu/cubyz/libs.nix {}).zigDeps' --check
```

`emacsPackages.ghostel.zigDeps` is not cached so I tested without `--check`:
```sh
nix-build --option sandbox true -A emacsPackages.ghostel.zigDeps
```

The fetchDeps in `blackshades` was tested by running this:
```sh
nix-build --option sandbox true -E 'with import ./. {}; (zig_0_14.fetchDeps {
    inherit (blackshades) src pname version;
    hash = "sha256-wBIfLeaKtTow2Z7gjEgIFmqcTGWgpRWI+k0t294BslM=";
}).tests' --check
```

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606006
base-commit: 6e2cc217c3d4dd29d74407c1796f7fdaa7b2ac3d
