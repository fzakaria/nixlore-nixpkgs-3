From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] hail: Add NixOS module
Date: Mon, 21 Aug 2017 14:30:05 +0000
Message-ID: <28442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28442
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is no NixOS module for [Hail](https://github.com/TaktInc/hail) yet.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

We have been running this module on our server for the last few weeks.

I am not so sure what to do about https://github.com/TaktInc/hail/issues/10 . This issue affects one when one tries to activate a NixOS profile using Hail, as hail will try to restart itself when a new profile is activated which wrecks havoc. There is a simple solution using ``systemd-run`` which we could add to the NixOS module. However, I am not sure if this belongs into the module or users of Hail should just implement this themselves. @shlevy What do you think?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28442
base-commit: 09779623b4c90aa8129fdb74cd6848afc47e19d4
