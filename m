From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] haskell-hakyll: add missing files, remove obsolete patch
Date: Tue, 17 Sep 2019 22:55:44 +0000
Message-ID: <68990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68990
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Unbreak the build.

###### Things done

 As the Hackage tarball does not contain all files from the git repo (which is hopefully fixed with https://github.com/jaspervdj/hakyll/pull/732), I manually pulled in two missing files from the newest release. Also I removed an unnecessary patch.

I guess it doesn't really make sense to merge this, as https://github.com/jaspervdj/hakyll/pull/732 will be merged soon probably and we can wait for the next release from upstream. I did this patch more for myself to see wether I fixed the issue. Maybe anyone else wants to use this to temporarily fix their issue with hakyll.

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68990
base-commit: 742348dff5d3704190754820b482aac4a3a1a52e
