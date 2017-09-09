From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coin3d: include fix for newer compilers
Date: Sat, 09 Sep 2017 20:43:45 +0000
Message-ID: <29159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29159
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This manifests as a segfault in any applications that use the library.

###### Motivation for this change
Without this, FreeCAD just segfaults when started.  Thus, this is somehow also related to #28643, since FreeCAD builds, but does not run correctly without this.

###### Things done

Created a patch that fixes this issue.  See the comments in the commit for references.

1. Built FreeCAD without this patch and run -> segfault
2. Built FreeCAD and coin3d with this patch -> no segfault

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29159
base-commit: 4ff9e9e3330dc974f8ee935468d281881faa8dca
