From: "AerialX" <AerialX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] mspdebug: darwin fixes and enableParallelBuilding
Date: Sat, 30 Mar 2019 23:27:36 +0000
Message-ID: <58598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58598
X-GitHub-Login: AerialX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I didn't realise `enableParallelBuilding` wasn't the default behaviour, and the build needed fixing on darwin. mspdebug's makefile attempts to detect whether homebrew/fink/macports is used on the system, so this kicks it down the right execution path.

Also includes a precursor to #58600, which allows for plugging in the msp debug stack into the binary's runtimepath (mspdebug uses dlopen to find the library). The derivations themselves are left to the other PR, since they may need more thorough review or may not be appropriate for inclusion in nixpkgs etc.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58598
base-commit: b6f084797a4f4e38b6fdca49c750f8ea017f3e0a
