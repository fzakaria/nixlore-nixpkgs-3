From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] powerdns: fix build, 4.1.7 -> 4.1.9, fixing CVE-2019-10162, CVE-2019-10163
Date: Mon, 01 Jul 2019 00:19:25 +0000
Message-ID: <63967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63967
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://doc.powerdns.com/authoritative/security-advisories/powerdns-advisory-2019-04.html
https://doc.powerdns.com/authoritative/security-advisories/powerdns-advisory-2019-05.html

`powerdns`'s build was broken by the recent default `libressl` switch to 2.9. While we should chase down and fix what's causing that failure, there's the pressing concern of these two CVEs - so I've just switched `powerdns` back to `libressl_2_8` for now, then bumped to 4.1.9.

~Note: I have **not** yet completed a `nox-review` for this.~ Ok, there aren't any reverse dependencies.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63967
base-commit: 76a50f0f85062390e35c88aee352defe1a226aee
