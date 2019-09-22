From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] systemd: remove local-fs.target, which was accidentially added to systemd 243
Date: Sun, 22 Sep 2019 15:20:09 +0000
Message-ID: <69253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69253
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
```
commit 528ac1429a8b086788926931c0a7e3386fd93183
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Sep 22 15:06:03 2019 +0200

    systemd: don't use a custom repo anymore, but apply patches on top of systemd's sources
    
    Keeping a custom branch and cherry-picking patches on top of vanilla
    systemd has proven to be error-prone and hard to sync far too often.
    We ship a chunk of patches in nixpkgs, and slowly move them to upstream
    or fix inside NixOS where possible.
    
    This patch simply inlines all the current commits on top of vanilla
    systemd 243.

commit 85dd4eadda5ea5e7aef5998bdeac95ee14ddc5c6 (flokli/systemd-local-fs, systemd-local-fs)
Author: Florian Klink <flokli@flokli.de>
Date:   Sun Sep 22 15:08:46 2019 +0200

    systemd: drop 0002-sysinit.target-Drop-the-dependency-on-local-fs.targe.patch
    
    We removed that patch in our 242 branch, but somehow it landed in 243
    back again.
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69253
base-commit: e8efeaac4f2abcefb1f0bbbca5ec0ce7e4be1ce0
