From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssh: ensure sshd works with alternative allocators
Date: Thu, 19 Nov 2026 19:28:35 +0000
Message-ID: <590565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590565
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119192835.XORaSt3BdkDv8F8Z-SKNy7qZwDayViHhBZwgmxonces@z>

Fixes `sshd` when using `jemalloc` globally on aarch64.

1st commit here runs all the `openssh` NixOS tests under `jemalloc`, which fails on aarch64 with errors like:

```
> nix-build -A nixosTests.openssh-jemalloc 
...
server-no-openssl # sshd-session[769]: ssh_dispatch_run_fatal: Connection from 2001:db8:1::2 port 52824: memory allocation failed [preauth]
!!! Test "no-openssl" failed with error: "command `ssh … server-no-openssl true` failed (exit code 255)"
```

2nd commit adds a [ChromeOS](https://lists.mindrot.org/pipermail/openssh-unix-dev/2023-December/041095.html) patch which fixes it. The same patch is carried by [Gentoo](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-misc/openssh/openssh-10.6_p2.ebuild#n77). [Fil-C](https://github.com/pizlonator/fil-c/blob/v0.687/projects/openssh.projeny#L4034-L4041) implements the same change as well.

I also tried running the NixOS tests under `scudo` / `mimalloc`, they both passed even before the patch. So unsure what exactly causes `jemalloc` to hit this, and not the others. The original patch was written for a `scudo` issue which doesn't seem to trigger anymore.

Unsure if this is worth the burden of carrying a long-term patch for, given the upstream report hasn't had any response in nearly 3 years. But thought I'd open the PR anyway, in case someone else has hit this.

Related to #157451

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590565
base-commit: 024a2576894a25ed8abfe4b3da032889af2d9c64
