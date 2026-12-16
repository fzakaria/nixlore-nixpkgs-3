From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/netboot: fix build
Date: Wed, 16 Dec 2026 10:23:16 +0000
Message-ID: <603137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603137
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216102316.2SSpZ7VZdWA705-dm_OW3_xBTzjxjMs4wRlyNeTDHNQ@z>

`makeInitrdNG` tries to [default this symlinks argument to `{}`](https://github.com/NixOS/nixpkgs/blob/d1500c6f1c515db171197cc41d204d4b8a957cc1/pkgs/build-support/kernel/make-initrd-ng.nix#L56).

However, `callPackage` instead injects the `symlinks` *package* (`pkgs/by-name/sy/symlinks/package.nix`), which gives this funky error (note symlinks-1.4.3 in the output):
```console
$ nix-build ./nixos/release.nix -A netboot.x86_64-linux
these 2 derivations will be built:
  /nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv
  /nix/store/h2hz66zq7rhy5fjbilxhlkihn8xb1cla-netboot.drv
building '/nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv'...
Error: failed to parse JSON '{"contents":[{"source":"/nix/store/gs33mnvg37mysch9j00dq9qky75h34zq-squashfs.img","target":"/nix-store.squashfs"}],"symlinks":"/nix/store/rvf31793s5krppaplmfb0b1gjnzkfc1i-symlinks-1.4.3"}
' in "/dev/fd/63"

Caused by:
    invalid type: string "/nix/store/rvf31793s5krppaplmfb0b1gjnzkfc1i-symlinks-1.4.3", expected a map at line 1 column 186

Location:
    src/main.rs:326:60
error: Cannot build '/nix/store/s30f3nyvnk1qvyilmrprlqk4iy2137wy-initrd.drv'.
```
This was broken in https://github.com/nixos/nixpkgs/commit/3f1259cfc05f3c961aea27bc3bc79345aad69647 when `pkgs/build-support/kernel/make-initrd-ng.nix` gained this `symlinks` argument.

I've audited nixpkgs and there's only one other place where we call `makeInitrdNG`, and it already passes the `symlinks` argument: <https://github.com/NixOS/nixpkgs/blob/d1500c6f1c515db171197cc41d204d4b8a957cc1/nixos/modules/system/boot/systemd/initrd.nix#L175>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/603137
base-commit: d1500c6f1c515db171197cc41d204d4b8a957cc1
