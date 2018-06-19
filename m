From: "dje4321" <dje4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Grub: default is signed int. Fixes #42152
Date: Tue, 19 Jun 2018 06:15:05 +0000
Message-ID: <42211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211
X-GitHub-Login: dje4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
grub.default is type signed int but grub supports passing "saved" as the default option to boot the previous os. 

Breaks compatibility with exsisting nixos configs but just requires changing the option from int to str.  

###### Things done
set boot.loader.grub.default to type.str and set install-grub.pl to use str

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) tested against `boot.nix boot-stage1.nix`
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [N/A] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42211
base-commit: 5b09fe1098f47dbf661b4ec21a5b0abef8808794
