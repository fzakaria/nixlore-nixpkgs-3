From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magma: 2.0.2 -> 2.0.2, 2.3.0, 2.4.0, + mklSupport
Date: Mon, 28 Jan 2019 21:52:36 +0000
Message-ID: <54846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54846
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I am trying to use magma with cuda-10, which involved bumping magma to 2.3.0 to support my gpu's architecture. Note that this PR uses the default `cudatoolbelt` so nuances addressed in #54836 do not apply here.

From what I can see on their website [the current stable version seems to be 2.3.0](http://icl.cs.utk.edu/projectsfiles/magma/doxygen/installing.html). That said, it looks like 2.4.0 is complete and v2.5.0 is in active development. I've included all of the versions listed, except for 2.5.0, using [cudnn/default.nix](https://github.com/NixOS/nixpkgs/blob/5f755425a1fb461b429f40c6bc5c9bf5975234fc/pkgs/development/libraries/science/math/cudnn/default.nix) as a reference for the code.

Magma also supports mkl, I've added it as an optional dependency.

Again, from #54836, I'm not terribly affluent with building nix packages (many kudos to @tstat for helping me get through the build errors). I've tested this on ubuntu with 2.3.0 and 2.4.0 with defaults, mkl, and with cuda-10. I can't build 2.0.2 on my machine because of an incompatible gpu architecture.

CI should break because I'm not sure how best to package this in `pkgs/top-level/all-packages.nix`, I'm hoping for some feedback/guidelines here.

Thank you!
-s

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54846
base-commit: c259cbe19fe943efbf948ce8d433b22efb325e7c
