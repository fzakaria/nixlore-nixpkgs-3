From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 14:21:57 +0000
Message-ID: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Shim to sys/xattr.h and add upstream patch to fix issues with fakechroot.

resolves #53716

Similar to fedora and gentoo:

- https://src.fedoraproject.org/rpms/attr/blob/7244374ddecc5a63e336b6d3a96021c9fa14f4dd/f/attr.spec#_89
- https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-apps/attr/attr-2.4.48-r3.ebuild?id=077738eb8a9905827e615ddb1ac2e788337b1291#n75

cc @pbogdan hopefully just symlinking like this should work?

###### Things done

Built bcachefs-tools (without https://github.com/NixOS/nixpkgs/pull/53919 which fixes it independently) and things seemed to work.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/53946
base-commit: 5a3670b83c238e1e42102b2e032566eea8c37cea
