From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mathcomp 1.6.1 and related fixes
Date: Sat, 28 Jan 2017 07:19:49 +0000
Message-ID: <22223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22223
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The Coq libraries mathcomp, coquelicot, and interval are currently broken in `nixpkgs` with Coq-8.6.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The `mathcomp` fix is as follows: the `mathcomp` install keeps its own copy of the `ssreflect` library (and therefore no longer uses it as input nor propagates it). This seems wrong, but I tested the `interval` library which depends on both `mathcomp` (directly) and `ssreflect` (through `coquelicot`) and that worked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22223
base-commit: 9027474b7e05c9e542979127962ad483d1198e66
