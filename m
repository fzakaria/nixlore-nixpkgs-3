From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 09 Mar 2019 14:42:01 +0000
Message-ID: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

This is the next completely ready piece of #56227.

The four commits from master proceeding this branch, namely 570aed4b46916551da969c4daeef0322461ac2fe 4a647dd225571e91d81c1306c69e3473fdd9a8c5 5aa813dcc942d05485b89a89e734d231f31eaa9f 83ae1ffed43f5dc54bcfd58655974293d215df6e, are the previous completely ready piece cherry-picked onto master from #56227 by @danbst.

The previous piece introduced option checking to `pkgs`, this piece marries it to `nixpkgs.config` option of NixOS.

To make this marriage possible I had to type `packageOverrides` in `pkgs` (to remove ad-hoc processing of `nixpkgs.config` in the corresponding NixOS module). To type `packageOverrides` I had to revive `types.functionTo`.

# `git log`

- check-meta.nix: move options to `config.nix`

  This also makes "Unfree" and "Insecure" options homogenous.

- lib: resurrect `types.functionTo`

  This reverts commit 4ff1ab5a56f1280d2de319ad4eb4b2796e07ed35.

  This type was removed because it usually implies a bad design. However, since that
  commit NixOS modules that can't live without it implemented several ugly ad-hoc
  replacements for it while other modules that could make a good use of it
  simply suffer. See the following commits.

- pkgs/top-level/config.nix: add various `packageOverrides`

  Hm, Haskell's one is actually an overlay.

- lib/modules.nix: rename _file -> file in unifyModuleSyntax

  ... and change all of its uses.

  Strangely enough, before this `_file` was in the public interface of the module
  system while `file` was used internally by `lib.evalModules` code
  after `lib.unifyModuleSyntax` was applied.

  `_file` attribute was introduced in 800f9c203728ee84d50181af6fa34ac9e5c04e73 but
  I see no reason behind having "_" in the name there, all other attrs
  processed by `lib.unifyModuleSyntax` keep their names between its input and output.

  On the other hand, renaming `_file` into `file` makes `lib.unifyModuleSyntax`
  accept its own output which is useful in cases when you want to modify
  modules before shoving them into `lib.evalModules` but you don't want to duplicate
  `lib.unifyModuleSyntax`.

- lib/modules.nix: make unifyModuleSyntax idempotent

  The previous patch made it accept its own output, this also makes it
  idempotent.

- lib/modules.nix: simplify pushDownProperties

- lib/types.nix: add opaque type

- pkgs/top-level/impure.nix: move defaults into the preceding `let` block

- pkgs/top-level: introduce `configs` argument and marry `nixpkgs.config` of NixOS to it

  This types `nixpkgs.config` of NixOS with `types.opaque` type and applies the
  resulting evaluated value to the newly introduced `configs` argument of `pkgs`.

  The new `configs` argument is like the old `config` argument (still available for
  convenience) but a list.

  This design was chosen because we can't just make a submodule out of
  `pkgs/top-level/config.nix` in NixOS because

  - firstly, we would have to duplicate all the magic `pkgs/top-level/default.nix`
    does to `config` in NixOS,

  - secondly, in principle, we might not have all the arguments needed by
    `pkgs/top-level/config.nix` in NixOS because some of them can be
    computed internally by `pkgs` (this is not a problem now
    but it will be a problem in use-flags patchset that comes after), thus all
    of those computations will need to be duplicated too,

  - thirdly, doing it this way keeps NixOS and pkgs separated, so that, in
    principle, one could replace NixOS with an alternative thing without duplicating
    all of the above once again and/or one could use separate module and type
    systems between NixOS and pkgs (`types.opaque` is trivial to
    implement in any type system and pkgs can use "types-simple" of #37252 today,
    if we were to wish it so).

  Note that since this design removes the need to do any preprocessing of
  `nixpkgs.config` in NixOS all the ad-hoc merging code was removed. Yay!

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (1):
    - tests.nixos-functions.nixos-test
- On aarch64-linux: ditto
- On x86_64-darwin: noop

/cc @dtzWill @Ericson2314 @matthewbauer @7c6f434c @Infinisil @edolstra from the previous PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57123
base-commit: 006a699e693da92bc9f31775a7e0825a33a5063c
