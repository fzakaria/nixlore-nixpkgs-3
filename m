From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC on ARM platforms
Date: Tue, 02 Jan 2018 20:39:53 +0000
Message-ID: <33353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33353
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GHC 8.2.2 does not bootstrap on either `armv7l-linux` or `aarch64-linux`. 

(However, `ghc802` is currently working on `armv7l-linux` in as of aecc868ac12c2a8fd5aaa5e6201df34afaf67c8d)

## Technical details

Now that #29688 is merged, it should be possible to build GHC and `haskellPackages` on both ARM platforms. I have an [an overlay](https://github.com/quixoftic/quixops-modules/blob/57178082a2a7cf0b42a9af3e14721fe7a92487ce/overlays/haskell.nix) that I've been using for GHC on ARM for several months, so it definitely works with a bit of hand-holding for ARM. 

I propose we track the remaining impediments here:

- [x] Currently `ghc822` bootstraps using `ghc7103Binary`. That will never work for `aarch64-linux` so we should bootstrap from `ghc821Binary`, instead. I have opened #33350 for this change because it should probably be done separately, as it affects the existing, working GHC platforms and is straightforward to review. [*edit*: #33350 has been merged]

- [x] `armv7l-linux` won't bootstrap with `ghc821binary` because that build has an explicit LLVM dependency. (See https://www.haskell.org/ghc/download_ghc_8_2_1.html#linux_armv7). That is easy enough to fix and something I had done in my GHC for ARM overlays, so I will work on that next. [*edit*: #33405 fixes GHC on `armv7l-linux`]

- [ ] [*edit*: new issue] `ghc822` does not bootstrap on `armv7l-linux` due to a segfault during `stage2`. mitchy on IRC is able to reproduce the exact same behavior I am seeing on NixOS on Alpine Linux, so this definitely appears to be an upstream regression. mitchy will file an issue upstream. ~~I would like to propose that we make `ghc802` the default on `armv7l-linux` until the issue is fixed as `ghc802` is working very well for me on that platform and a good number of popular `haskellPackages` in `master` still build fine on that version of GHC.~~ [*edit*: I think @peti is probably right that doing the override in `nixpkgs` is not necessary at this point.]

- [ ] The `ghc821Binary` build for `aarch64-linux` also has an explicit LLVM dependency, but `haskellPackages` for that platform won't even evaluate because apparently evaluating `haskellPackages` needs `ghc7103Binary`, even if `ghc822` is bootstrapping with `ghc821Binary`. I haven't dug into that yet but it probably has something to do with one or more of `hscolour`, `alex`, or `happy`.

- [ ] It would be nice to get Hydra building at least some core `haskellPackages` on `aarch64-linux`. As far as I know, there are no `armv7l-linux` build hosts so support for that platform on Hydra is probably not possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33353
