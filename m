From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux-common-config: Refactor, clean up
Date: Sat, 05 Aug 2017 02:15:59 +0000
Message-ID: <27949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27949
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Refactor and clean up common kernel configuration.
Some of our kernels were throwing out plenty of warnings and this gets rid of them.
Also, it is now much easier to find out what options are valid for which kernel versions and feature toggles.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I built `nix-build -A <PKG>.configfile` for
- `linux_3_10`
- `linux_4_4`
- `linux_4_9`
- `linux_4_12`
- `linux_hardened_copperhead`
- `linux_samus_4_12`
- `linux_testing`
- `linux_chromiumos_3_18`
- `linux_rpi`
- `linux_mptcp`
- `linux_minipli` (from #27935)

None of the above report any warnings (or errors) anymore.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27949
base-commit: 638b67146dc74b0fe606a49b9daebc921207e675
