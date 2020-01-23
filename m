From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] [WIP] treewide: fix dead urls
Date: Thu, 23 Jan 2020 17:23:59 +0000
Message-ID: <78376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78376
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Following #78265 I thought I would try and tackle all the dead links listed in Repology, by both updating the ones that were moved and listing explicitly projects that are nowhere to be found. This is still WIP as there are 279 remaining pkgs for me to go through.

List of really dead projects with unfindable homepages and/or source directories (so far):
```
cernlib (http://cernlib.web.cern.ch)
libesmtp (http://www.stafford.uklinux.net/libesmtp/)
x86info (http://codemonkey.org.uk/projects/x86info/)
zdelta (http://cis.poly.edu/zdelta)
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78376
base-commit: ace14c5b388ae63b8d38f7f67be1562cf1ad92aa
