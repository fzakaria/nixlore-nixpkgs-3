From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] top-level: No `gccCrossStageFinal` needed anymore
Date: Wed, 20 Sep 2017 19:45:42 +0000
Message-ID: <29610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29610
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`gccCrossStageFinal` has been removed in lieu of the normal `gcc*` attributes, which will now work fine.

The only downsides to this are

1. `gcc.cc.override` in the definition of `gccCrossStageStatic no longer works, but that was kind of infinite-recursion-prone all along.

2. Some contortions are needed to avoid a mass rebuild, but that can be cleaned up longer term. I rather merge this now, and send a much lighter PR to staging to do that.

###### Things done

No native or cross hashes changed!

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29610
base-commit: 62f8e255a49e485742096bf985cd81d3af9280e6
