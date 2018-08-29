From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nfs-utils: 2.1.1 -> 2.3.2, integrate libnfsidmap
Date: Wed, 29 Aug 2018 13:01:56 +0000
Message-ID: <45748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45748
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update, replaces #41285 .

Previously, `nfs-utils` (2.1.1) and `libnfsidmap` (0.25) had different versions and different (potentially inconsistent) sources. Switch the source to kernel.org.

Current version `nfs-utils` 2.3.2 integrates building `libnfsidmap` from the same source, so there's no need for a separate package. Put `libnfsidmap` in `nfs-utils.lib` and remove `libnfsidmap` as a separate package.

Adapt `sssd`, the only other package using libnfsidmap.

nfs3 test passes.  ~~WIP becuse the NFS4 test still fails with this update (like with the nfs-utils bump in #41285) - still need to investigate that.~~  Update: nfs4 test fixed.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @abbradar @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45748
base-commit: 4caab41c1b4b57d9d971a1c1e5c4da35648615d4
