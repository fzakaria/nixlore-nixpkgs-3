From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell-generic-builder: disable library-for-ghci by default
Date: Thu, 11 Apr 2019 04:16:17 +0000
Message-ID: <59297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59297
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit disables the library-for-ghci flag passed to `Setup configure` in the Haskell generic-builder.nix file.

This stops HSfoo.o files from being built.  Building HSfoo.o files cause doctest to take an extremely long time to load dependencies when running.

This is a follow-up from https://github.com/NixOS/nixpkgs/pull/58743.  There is more explanation on that PR.

###### Motivation for this change

It is debatable as to whether or not we should make this change.

The reasons in favor of making this change:

- Doctest now works for large packages with many dependencies without taking a lot of time to run.  This has been a problem for us at work.  I've also run into this personally with the Haskell package Termonad: https://github.com/cdepillabout/termonad/issues/15
- It appears that both `stack` and `cabal` use `--disable-library-for-ghci` by default.  It makes sense that nixpkgs would follow this.
- Disabling `library-for-ghci` reduces the build times very slightly.  The resulting output takes up slightly less disk space.  (I don't think this is a particularly compelling reason though.)

The reasons against making this change:

- Maybe someone is depending on `--enable-library-for-ghci` being used?  Maybe disabling it would break their build/workflow somehow?  I have done a bunch of searching around this issue trying to figure out what is going on here, and I haven't found any reference to anyone specifically enabling or disabling `library-for-ghci`, so I would doubt anyone is actively depending on it (although there is a possibility).
- The GHC documentation claims that enabling `library-for-ghci` causes packages to be loaded into GHCi slightly quicker than when it is disabled: https://github.com/NixOS/nixpkgs/pull/58743#issuecomment-478866824.  However, in the case of `doctest` (which loads packages uses the GHCi API), this seems to not be the case.  I don't know what is going on here.

My personal opinion is that we should merge this PR and disable `library-for-ghci` by default.  I think it is more important that commonly used tools like `doctest` work well, than having libraries (sometimes?) load slightly quicker in GHCi.

At some point in the future, I imagine it would be best if we could figure out what's going on with doctest, and whether the bug lies in our nix stuff, doctest, Cabal, GHC, etc.

Pinging @peti.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59297
base-commit: 23b503c558955efd683ee9ce4f5194d9372c8455
