From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] Make cross-compiling with the crossSystem argument work
Date: Wed, 07 Sep 2016 06:24:19 +0000
Message-ID: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I would like to be able to compile software for systems that do not have Nix.  It looks like nixpkgs has a `crossSystem` argument that should allow this, but when I tried to use it, I encountered a bunch of problems.

The main problem was that the `crossSystem` argument affected a bunch of native derivations, such as gcc5, so when I tried to cross-compile, Nix would needlessly try to rebuild the stdenv, and encounter some error.

Another issue was that the cross compilers were built using the bootstrap tools instead of the normal stdenv, and they were built using gcc.cc.override which seems invalid to me.  Fixing this issue was the final thing that allowed me to successfully cross-compile for the Raspberry Pi.

See my detailed commit messages for more info.  (I actually redid the commit history before submitting this pull request to make it easy for reviewers to follow.)  Thanks!
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tried to run `nix-shell -p nox --run "nox-review wip --against d4eac027"` but its [error message](https://gist.github.com/DavidEGrayson/efc54d4637c7e521227abb53eb1b3030) did not make much sense to me.  It looks like it tried to evaluate `libcCross1` without specifying a `crossSystem` argument, which is invalid (just like it would also be invalid to evaluate libcCross).
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The main way I tested this PR was by applying `nix-build` to [this Nix expression](https://gist.github.com/DavidEGrayson/8d61032e523b3bc8bbca0c4b281afb52).  That Nix expression does several things: it ensures that the gcc5 in my pull request does not get affected by the crossSystem argument.  It also ensures that my pull request does not affect any native GCC derivations, so we will not need a mass rebuild.  It also compiles the "hello" package for the Raspberry Pi.

---
###### Future work
- I am only touching the GCC 5 recipe in this pull request, but we should apply my fixes to GCC 6 after they are accepted.
- The test I added in the new directory `test` should be automatically run by Hydra.  I do not know how to set that up.
- Note that this pull request only makes cross-compiling work if the build system is Linux.  A bit more work would be needed to make cross-compiling work on Darwin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18386
base-commit: f9281609aef096cac905cd1081aacc9193ad273f
