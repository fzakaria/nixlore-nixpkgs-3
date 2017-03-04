From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use default OCaml compiler for Coq 8.4 and change default Coq to 8.6
Date: Sat, 04 Mar 2017 16:26:09 +0000
Message-ID: <23490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23490
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR is two-fold:
- The first commit changes the version of OCaml used to build Coq 8.4. There is no reason to pin it to OCaml 4.01 while the default version (4.02) works fine.
- The second commit changes the default version of Coq to the latest version (8.6). There is no reason to keep it bound to 8.4 while most important libraries and development (mathcomp / compcert ...) have been ported to 8.6.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of most binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23490
base-commit: 199f57079ccbbe6db8e3dbe9c59112005067a9c9
