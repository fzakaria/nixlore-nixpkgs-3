From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libdislocator: init at 2.52b
Date: Wed, 13 Feb 2019 22:10:48 +0000
Message-ID: <55736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55736
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`afl` comes bundled with this useful little `malloc`-wrapper which we don't currently build. Would be good to expose this to users. A few odd things about this package though where I don't know if I made the right decision:

 - The source being bundled with `afl`, it doesn't really have a version number of its own. So I made it inherit `afl`'s version.
 - I exposed the `libdislocator` package in the top-level namespace because it's usable (and useful) outside the context of `afl`, but the nix file lives in `afl`'s directory and directly pulls in `afl.src` instead of just being totally independent. Weird?
 - This being a raw `.so` library where the intended use is through e.g. `$ LD_PRELOAD=/path/to/libdislocator.so ...` I didn't know how to expose this to the user's environment. The most convenient thing seemed to be to add this tiny script `get-libdislocator-so` to live in the user's path and allow them to do `$ LD_PRELOAD=$(get-libdislocator-so) ...` in the same vein as `pkg-config` and similar tools.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55736
base-commit: aee2dc8899ddc1636142715c5bb911d6a185073a
