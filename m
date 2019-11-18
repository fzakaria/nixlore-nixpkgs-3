From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alex: drop patch
Date: Mon, 18 Nov 2019 16:10:29 +0000
Message-ID: <73693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73693
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

simonmar/alex#140 was merged and the patch has been applied in alex
version 3.2.5 so the build is broken trying to re-apply the patch.

###### Motivation for this change

Build is currently broken:
```
toonn@terra ~/s/nixpkgs> nix-shell -p haskell.packages.ghc881.alex
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/m1kpjzmnknjj3id1z99vxm6n2vgjaj94-alex-3.2.5.drv
building '/nix/store/m1kpjzmnknjj3id1z99vxm6n2vgjaj94-alex-3.2.5.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/w80d6hkln8677c0rs8adn69bydmblf24-ghc-8.8.1.
unpacking sources
unpacking source archive /nix/store/x90v6grkvnasfb4k6x529vi993yghv14-alex-3.2.5.tar.gz
source root is alex-3.2.5
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file alex-3.2.5/tests/unicode.x
patching sources
applying patch /nix/store/zd1s3kb85vkry8wfz21x8yccwx1xmpyr-deaae6eddef5186bfd0e42e2c3ced39e26afa4d6.patch
patching file tests/default_typeclass.x
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file tests/default_typeclass.x.rej
builder for '/nix/store/m1kpjzmnknjj3id1z99vxm6n2vgjaj94-alex-3.2.5.drv' failed with exit code 1
error: build of '/nix/store/m1kpjzmnknjj3id1z99vxm6n2vgjaj94-alex-3.2.5.drv' failed
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73693
base-commit: 01037b305caf5b54f27550d81b13f77bf0d49033
