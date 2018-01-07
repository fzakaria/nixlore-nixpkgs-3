From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] raiblocks: init at 9.0 [WIP]
Date: Sun, 07 Jan 2018 15:58:28 +0000
Message-ID: <33574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33574
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE: This is work in progress, not working yet. Hoping to get some help here..**

###### Motivation for this change

Add raiblocks wallet:
- https://raiblocks.net/
- https://github.com/clemahieu/raiblocks

Build instructions: https://github.com/clemahieu/raiblocks/wiki/Build-Instructions#build-raiblocks

I get the following error in cofiguration phase:
```
-- The following REQUIRED packages have not been found:
 * Boost (required version >= 1.57.0)
-- Configuring incomplete, errors occurred!
```
Any ideas how to make CMake find Boost? Or maybe I'm doing this totally wrong altogether.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33574
base-commit: a769ffc85c5f824fcb089974948291af655621ae
