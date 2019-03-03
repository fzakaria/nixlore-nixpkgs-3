From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] wireshark: 2.6.6 -> 3.0.1 [RDY]
Date: Sun, 03 Mar 2019 10:39:49 +0000
Message-ID: <56776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56776
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
full changelog
https://code.wireshark.org/review/gitweb?p=wireshark.git;a=blob;f=ChangeLog;h=132c0093ac247b015dee713aee9bbdceafff9ac3;hb=937e33de60bcfcd6f68e7250e5e6914ae1d1e1e4

higher level changes:
https://code.wireshark.org/review/gitweb?p=wireshark.git;a=blob;f=NEWS;h=e8da4fb667fde0ff6107c2c861f4cb7f33f3bfda;hb=937e33de60bcfcd6f68e7250e5e6914ae1d1e1e4

###### Things done
Removed gtk support

~~I end up with "cycle detected in the references of" mentioned in https://github.com/NixOS/nix/issues/1741 . I noticed the generated pkgconfig file $dev/wireshark.pc has a wrong libdir while its includedir is fine https://paste.ubuntu.com/p/tkM277HCdv/~~
Problem fixed, cmake files were referring to $dev. I moved them to $dev.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56776
base-commit: 2fdca0eb58698a1c379d55e23a6dbde51416e048
