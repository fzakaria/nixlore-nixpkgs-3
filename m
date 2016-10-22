From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: throwEvalHelp performance
Date: Sat, 22 Oct 2016 18:14:32 +0000
Message-ID: <19779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19779
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Converting to a list of characters only to uppercase the first letter is not ideal.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

outtake from evaluation statistics (`nix-env -qa`):

| value | pre | post |
| --- | --- | --- |
| time elapsed: | 2.407 | 2.308 |
| environments allocated: | 476392 (17245712 bytes) | 465818 (16991936 bytes) |
| list elements: | 279456 (2235648 bytes) | 264528 (2116224 bytes) |
| list concatenations: | 24008 | 23386 |
| values allocated: | 1688496 (40523904 bytes) | 1664237 (39941688 bytes) |
| number of thunks: | 1393297 | 1388320 |
| number of thunks avoided: | 945625 | 931320 |
| number of attr lookups: | 424122 | 422878 |
| number of primop calls: | 221019 | 213555 |
| number of function calls: | 347026 | 337074 |
| total allocations: | 203850048 bytes | 202894632 bytes |
| total Boehm heap allocations: | 245686752 bytes | 244413360 bytes |

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19779
base-commit: c78ccb92ec0607b9d7b2b3da13643d6cbce71a34
