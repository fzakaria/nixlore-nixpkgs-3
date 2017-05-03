From: "loupgaroublond" <loupgaroublond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Update terragrunt to latest release 0.12.5
Date: Wed, 03 May 2017 05:29:12 +0000
Message-ID: <25472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25472
X-GitHub-Login: loupgaroublond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the terragrunt version, sets its sha256 sum and sets a dependency
on the latest Terraform 0.9.4

This is still a WIP with @shlevy 

###### Motivation for this change

Terraform 0.8 has some broken stuff with respect to modules, to use terragrunt with 0.9.x, you've got to update to the bleeding edge latest release.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25472
base-commit: a91813023b0db49e34d636d6ecd3ff78962f0390
