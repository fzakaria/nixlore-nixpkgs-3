From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] Lua/luarocks packaging improvements
Date: Fri, 14 Jun 2019 02:27:09 +0000
Message-ID: <63108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63108
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I got annoyed by some issues in the existing luarocks packaging infrastructure while trying to use it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
    - Well, I used `--dry-run` and built the attrs separately for easier debugging
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
    - "Relevant documentation" is only up to date in the sense that there is no existing `buildLuarocksPackage` documentation, something this PR does not change ;).
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Details of the changes are given in the commit messages. Broadly:
- Improved the `update-luarocks-packages` script
- Fixed several bugs in and made improvements to `buildLuarocksPackages`
- Migrated as many Lua packages as possible from hand-written derivations to generated luarocks-based ones

I've done some history editing to break up the commits into somewhat-logical groupings to make things easier to look through. Interim commits don't necessarily represent a working state for nixpkgs, though.

Some possible issues:
- prosody's `withDBI` argument won't work on its own now, as `luadbi` has been split into the front-end `luadbi` module and the back-end `luadbi-mysql`, `luadbi-postgresql`, and `luadbi-sqlite3` modules. I *think* it should be sufficient to build prosody with arguments like `withDBI = true; withExtraLibs = [ lua.pkgs.luadbi-sqlite3 ];`, for example, but I don't have a prosody setup to test with.
- I've removed various Darwin-specific makefile/builder tweaks in the Lua packages that were moved to generated luarocks ones. These *should* be unnecessary in the new packages, as in each case the package uses luarocks `builtin` build type, which is theoretically cross-platform. But I don't have a mac to test this assertion with.
- I've tested that the main executables of each affected package (that has executables) run without throwing related errors, but that's not a guarantee they're working, of course.
- `torchPackages` were broken before, and still are now. I spent some time and effort looking into getting them to build, but while most of it isn't too bad, torch itself and some of its dependent torch-specific packages do some fairly wonky things and make bad assumptions in their cmake files.
    - e.g. torch assumes that the location of the `lua` binary and the install directory for torch are under a shared `$PREFIX`, and that it is OK to write to the system Lua share directory.
    - They've been broken in unstable for months now. Is anyone actually using this in nixpkgs? @grwlf?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63108
base-commit: 4cb64dba392ea83f32a9418c3538d71e6e970a6c
