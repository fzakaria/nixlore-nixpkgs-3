From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libibverbs,librdmacm: remove in favour of rdma-core
Date: Tue, 23 Oct 2018 16:54:11 +0000
Message-ID: <48899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48899
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`libibverbs` and `librdmacm` are outdated and have been replaced by the package `rdma-core`. Their latest version in nixpkgs was from 2014 (https://downloads.openfabrics.org/verbs). All dependencies to these two packages have now been removed in nixpkgs (https://github.com/NixOS/nixpkgs/issues/34314).

`rdma-core` contains up-to-date versions of both libraries.

See https://github.com/NixOS/nixpkgs/issues/33090 and https://github.com/NixOS/nixpkgs/issues/34314 for details.
###### Things done
Removed both packages.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48899
base-commit: 13649b9eee16174f2e90369cfe68b017ea1d1014
