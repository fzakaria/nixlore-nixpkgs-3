From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] pythonPackages.mccabe fixup, hypothesis: 3.1.0 -> 3.5.2, flake8: 2.5.4 -> 2.6.2
Date: Sun, 02 Oct 2016 11:23:50 +0000
Message-ID: <19158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19158
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

mccabe was reverted in https://github.com/NixOS/nixpkgs/commit/25dcdc58d05a3e9421116a8bedd3a47815faf1f4 and the old version inited in https://github.com/NixOS/nixpkgs/commit/8eae96d70c18f2a1015796e8aa0ff84463f4711c
so we have the old version twice.

I also updated flake8 2.x to the latest released version to get rid of pep8
And while at it updated hypothesis.
We can split the hypothesis update I you prefer, but I built everything yesteday (3x webkit24x ...)

follow up to #19132 
cc @FRidh @7c6f434c 
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19158
base-commit: 4822ac1a181a5c7f4f960bc019412ed265c44119
