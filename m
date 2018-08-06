From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa: add patch to include driver path in cache key
Date: Mon, 06 Aug 2018 22:02:22 +0000
Message-ID: <44575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44575
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes #44183.  Also see #44383.

Mesa uses shared library mtimes as a key to its shader cache, however everything in /nix/store has the same timestamp, so it may incorrectly use shaders from the wrong version of mesa/llvm.  This has manifested itself as a complete system hang when booting a system on mesa 18.1 after previously using 18.0, or vice-versa.

This change adds the mesa driver store path to the cache key, which should make it sufficiently unique.  I've tried to keep the patch as simple as possible for ease of maintenance, and I've tested it with 18.0 and 18.1.

I also tested booting with mesa 18.0 on my system which is currently using 18.1.  It hangs without the patch, and works normally with it.

I have some ideas about how to upstream this, but it will probably require more intrusive changes which wouldn't be suitable for a nixpkgs patch.

@vcunat

edit: merged to staging because of mesa dependencies

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44575
base-commit: 05daf390b3a2d391d8990cb647e2ab3ab6487cf3
