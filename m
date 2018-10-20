From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/networking: add ipvlan option
Date: Sat, 20 Oct 2018 16:46:06 +0000
Message-ID: <48753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48753
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Largely adapted from the closely related macvlan implementation by @wkennington and @montag451.

Eventually got DHCP working for the tests, thanks to @dcbw and @gleber:
* https://github.com/containernetworking/cni/issues/17
* https://gist.github.com/gleber/9429ea43e6beb114250c3529b5c9d522

###### Motivation for this change

This change makes ipvlans as easy to use as macvlans.

Ipvlans can be considered instead of macvlans when there are restrictions on the usage of additional MAC addresses i.e. switch port security enforced by VM hosts.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
   - [X] networking.nix
   - [X] containers-macvlans.nix
   - [X] containers-ipvlans.nix (**NEW!**)
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48753
base-commit: 0b51a12e4839c1389797c478d315a73bf9dce073
