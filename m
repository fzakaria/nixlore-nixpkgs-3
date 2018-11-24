From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Treewide: use more HTTPS-enabled sources
Date: Sat, 24 Nov 2018 23:54:51 +0000
Message-ID: <51001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51001
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

More usage of HTTPS-enabled upstream sources :

- updated 4 modules to fetch over https and from URLs that are not dead ;
- http://launchpad.net -> https://launchpad.net
- http://src.fedoraproject.org -> https://src.fedoraproject.org
- http://people.redhat.com -> https://people.redhat.com
- http://www.spice-space.org -> https://www.spice-space.org
- http://anonscm.debian.org/ is not available anymore -> fetch some patches from https://salsa.debian.org now

Related: #13809

/cc @markuskowa @Infinisil @ryantm

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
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
GitHub: https://github.com/NixOS/nixpkgs/pull/51001
base-commit: 22ec5128d4e6e2473046b37340ff387da02b96c3
