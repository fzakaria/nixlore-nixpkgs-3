From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager-l2tp: 1.2.12 -> 1.7.0-dev
Date: Wed, 10 Apr 2019 05:07:40 +0000
Message-ID: <59250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59250
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what's the nixos policy regarding this release: it follows gnome rules and thus the odd version number indicates an unstable release.
Also the homepage contains a license warning https://github.com/nm-l2tp/NetworkManager-l2tp so it might be best to wait for an openssl 3 release before actually merging.
Meanwhile this is here for those who want to try and to prevent duplicate work. It works for me.
The closure size should increase as the package now requires openssl and nss.

Among the new features:
Adds user or machine TLS certificate support with L2TP/IPsec VPN servers cf:
https://github.com/nm-l2tp/NetworkManager-l2tp/blob/master/NEWS

This check has been added in https://github.com/nm-l2tp/NetworkManager-l2tp/commit/56e82afe1fa4193ac60a93b7724cd9cc65797af1,
    i.e. l2tp version 1.7.0.

The source is not the exact 1.7.0 since a commit was added afterwards to work around nixos limitations.:
https://github.com/nm-l2tp/NetworkManager-l2tp/commit/8a72e8f57f61083a8e0663103bb8c1394d93439a

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59250
base-commit: 2b377504e784d5b5ea27d99fb8c2fb8a108bec6a
