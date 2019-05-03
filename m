From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gcc9: init at 9.1.0 (released today)
Date: Fri, 03 May 2019 10:52:09 +0000
Message-ID: <60860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60860
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's just a trivial copy of whole gcc8 stuff, only with changed version string and hash.

###### Motivation for this change

https://gcc.gnu.org/gcc-9/changes.html
I see nothing relevant to packaging in the changes.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] N/A Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] N/A Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of **some** binary files (usually in `./result/bin/`)
  [A small project](https://knot-resolver.cz) built fine with the resulting compiler.
- [ ] _I'll post below._ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] N/A Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
/cc maintainer @Synthetica9.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60860
base-commit: 9a0596ee9738d8e23f9b8d628604c3a6c2517613
