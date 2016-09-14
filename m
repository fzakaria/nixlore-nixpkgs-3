From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/45] Janestreet
Date: Wed, 14 Sep 2016 02:19:16 +0000
Message-ID: <18572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18572
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

OCaml has switched its primary macro system in OCaml 4.02 to PPX (from camlp4).
Jane Street, who produces one of the OCaml basis libraries, took this opportunity to change their build system, rip out all of their camlp4 stuff, and replace it with PPX.
New libraries and programs which depend on the new PPX style macros are being released, so we need a way to support them.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

To deal with older compilers and packages, I did a few things in addition to packaging the new code:
- Each package which has transitioned to PPX has been renamed to packagename_p4, allowing its last camlp4 release to be referenced explicitly
- Each package which transitioned to PPX had an if statement added which will diversion to packagename_p4 if the compiler is too old, so OCaml 4.0.0, 3.1, etc will still be able to access e.g. "sexplib" rather than "sexplib_p4"
- Existing packages which referenced a transitioning package were pointed at the _p4 version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18572
base-commit: 1781e955779397e4c39d406909823841210df962
