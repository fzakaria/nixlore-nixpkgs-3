From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] go: make compiler usable for cross compiles
Date: Sun, 11 Nov 2018 06:51:32 +0000
Message-ID: <50223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50223
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Allow go compiler to be used in cross compiles

This makes the go compiler usable for cross compiles. Previously, specifying go as `nativeBuildsInputs` or `depsBuildBuild` dependencies resulted in a go compiler built for the wrong platform. Now it pulls in the appropriate build platform version.

I don't think `buildGoPackage` supports cross compiles, so existing go packages like `terraform` will still not cross compile. But one could now manually set up a go build that cross compiles without using `buildGoPackage`.

And go itself currently doesn't seem to cross compile; this PR doesn't change that.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions - gentoo with Nix 2.0.4
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50223
base-commit: 0ae3b49bb4222d52c34722a5b35ce30e0309bef4
