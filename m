From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] samba: remove defunct infiniband support
Date: Sun, 21 Oct 2018 20:19:21 +0000
Message-ID: <48794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48794
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Even if the `enableInfiniband` option is set to `true` it is ignored by the configure script and no depencies to `libibverbs.so` or `librdmacm.so` are contained in the output. Google does not yield much with respect to building samba with IB support.

I did try to get it working but both variants did not result in the configure script mention the attempt to check or build with IB support:
https://gist.github.com/markuskowa/76ef1e00df809e8aa1c3606d490d05ea

Proposing to remove the defunct IB support in favor of https://github.com/NixOS/nixpkgs/issues/34314

CC @wkennington
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48794
base-commit: a8e6a0c7927db1d1caee43d3e4d1d1f5fde90e88
