From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] openrazer: init at 2.6.0
Date: Wed, 10 Jul 2019 01:00:28 +0000
Message-ID: <64552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Picking up on #47009
It would be nice to be able to configure Razer stuff from NixOS, etc
###### Things done
- Kernel drivers for talking to Razer products (keyboards, mice, etc.)
- Daemon for talking to the kernel drivers.
- Python library for talking to the daemon.
- NixOS module hardware.openrazer which adds the kernel drivers and
daemon to a system.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

One question, though:
As this is in place of another PR that went silent, should I edit maintainers and just add myself?  Not sure what the proper route is.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64552
base-commit: 52be1a3de07163b8c418f9b89a9d89aef38ae629
