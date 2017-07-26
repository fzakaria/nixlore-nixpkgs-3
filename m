From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Wed, 26 Jul 2017 23:15:35 +0000
Message-ID: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For cross compilation, we need to have multiple cc-wrappers in use at once (usually so we can generate built-tools on the fly along with building the derivation itself). But cc-wrapper leaks a bunch of environment variables in its setup hook to be picked up by the wrapper scripts, so multiple cc-wrappers would stomp all over each other. The hack solution to that alone is simple---make sure the two cc-wrapper don't use the same identifiers, which `${infixSalt}` accomplishes.

The catch is that many derivations try to mess with this process by modifying those variables. I specially modified the setup hook to pick up "unsalted" environment variables from derivation itself (or an earlier setup hook...yikes), but derivations (like glibc; see the last commit) also inject bash to modify these too. `git grep 'export NIX_'` can give one a scale of this. ~~I do not yet have a general solution for how not to break these packages...~~

...Now I do. I do the conversion in add-flags instead. Also, normal host-platform-targetting env vars keep their existing notation, so this (at least by the standards of my recent PRs :D) is *highly* backwards compatible. The only semantics change I remember off-hand is that the `START_HOOK`s are now evaluated after `add-flags.sh`, but those are probably dead code---unused in nixpkgs at least.

This is best reviewed commit-by-commit, as some commits are basically seddish and bump up the diff count. Also start with #27879

[Longer term,  instead of an unconditional `envHook`, I'd like to use pkg-config. By default, cc-wrapper will inject the appropriate `pkg-config` invocations, but this can be disabled per-derivation. Derivations like `glibc` that want to be tricky instead call it or do a deferred injection themselves.]

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built stdenv on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Evaluated all of nixpkgs
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @orivej, as you have been working on this a fair amount lately.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27672
base-commit: b679e148bd0f13df4b11208f43a5148d7d292f0a
