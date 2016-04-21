From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] WIP: nixos: mkEnableOption on steroids for discoverable `man configuration.nix`
Date: Thu, 21 Apr 2016 00:10:19 +0000
Message-ID: <14860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14860
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a WIP on #9306. I wanted to implement this for a while now, and now it even kinda works, and generates pretty awesome man page if I may say so myself.

How to test this:
- Merge with your local branch.
- Do
  
  ```
  nix-build ./nixpkgs/nixos/release.nix -A manpages
  ```
  
  (you might need to set your `NIX_PATH`)
- Run `man result/share/man/man5/configuration.nix.5`.
- Lo and behold.
- Search, e.g. `/tmux`.
- Lo and behold again.

![screenshot](http://i.imgur.com/VrAxxsI.png)

Current problems:
- Needs a ton of refactoring in `nixos/modules`, I rewrote a bunch of pieces just for testing purposes, but `grep` shows that there's a lot of work there. Hopefully (but not likely), I will work that out till the end of this week.
- Ideally, this code needs to access `meta`s of all the packages, but broken derivations, derivations with unfree licenses, and derivations with assertions evaluate to exceptions. That's even more crazy: they fail differently:
  - Broken and unfree packages fail on `p.meta` access (in `stdenv.mkDerivation`).
  - Packages with assertions fail on `callPackage`, that is, access to `p`, that is, even before `mkDerivation`. Which makes sense, but that's too strict for both pretty and complete solution I had in mind.
  
  For now I just commented unfree (because I didn't want to mark them as "broken") and assert-failing packages out.
  
  The former case can probably be fixed by some kind of `stdenv` hack that pushes `meta` out as early as possible.
  The latter needs `nix` support for catching exceptions (and assertions) or a new style of derivation definitions a-la "nixos modules with assertions".
  If this got to be implemented somehow I would totally start generating and then searching a separate man page with descriptions of all the available packages instead of `nix-env -q`.
- As it turns out, quite a lot of nixos modules are nonfunctional simply because they refer to nonexistent packages. Rewriting them using this mechanisms highlights all of those previously invisible problems (which is good, but annoying).
- Names of the new functions are ugly, better ideas are very much welcome.

Questionable design decisions:
- The very first patch in the sequence. I think it's awesome, but your OCD towards lexicographical ordering might vary.
- `packages` in `mkOption`. At first I did a separate `mkOption`-variant for this, but then all the functions using it got really ugly. So I decided that emulating TeX bibliography is okay (the idea is that the last paragraph in the description says "what are those packages listed here for").
###### Things done
- [X] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14860
base-commit: dfb370ce5f3ba81ec04f5ccb4a3e3730e3c07929
