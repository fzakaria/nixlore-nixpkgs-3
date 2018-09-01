From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos-rebuild: use `nix build` and `nix copy`
Date: Sat, 01 Sep 2018 21:24:34 +0000
Message-ID: <45919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45919
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Get the nice progress indicators when running `nixos-rebuild`. Mostly fixes https://github.com/NixOS/nixpkgs/issues/45595.

###### Things done

- Replace `nix-copy-closure` with `nix copy`.
    - As I understand it, this is a straight replacement, provided we have the commit for [supporting copying drvs](https://github.com/NixOS/nix/commit/85530bcc0b4c61499f90fa6125c19beeb0f4485e). However, I think that might not be in our current version?
- Replace `nix-build` with `nix build`.
    - Due to https://github.com/NixOS/nix/issues/1930 we put the output in a temporary directory.
    - We also switch to running the function in our process instead of a subshell, so Nix thinks it's in a TTY and gives us the progress output.

I haven't attempted to touch any of the uses of `nix-instantiate`, since as I understand it there isn't a good Nix 2.0 replacement for the stuff that's being done there.

This is obviously going to need pretty careful testing, but I'm putting this up to get things going. I've tested it on my own machine and it seems to work nicely!

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45919
base-commit: 54cbcdf6a9cd586a950615c898cf76e754b60d58
