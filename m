From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Keep older versions of cmdliner and ocp-indent
Date: Wed, 31 May 2017 20:23:12 +0000
Message-ID: <26286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26286
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

PR https://github.com/NixOS/nixpkgs/pull/26195 (which upgraded `cmdliner` to version 1.0.0) introduced an issue because some ocaml packages are not yet compatible with it.

This PR keeps both versions of `cmdliner` (the old 0.9.8 and the new 1.0.0) and makes the old one the default.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26286
base-commit: 0cbcb95e1437ecd92592094aeb3f4fc516780c2a
