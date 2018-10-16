From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing documentation of fetchpatch
Date: Tue, 16 Oct 2018 14:53:42 +0000
Message-ID: <48569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48569
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetchpatch` has only basic documentation for its [options](https://github.com/NixOS/nixpkgs/blob/88ae8f7d55efa457c95187011eb410d097108445/pkgs/build-support/fetchpatch/default.nix#L8) so far.

For example, the `stripLen` and `includes`/`excludes` options aren't documented.

That makes it very error-prone to use.

---

For example, it would be useful to know that [`stripLen` to apply `-p`](https://github.com/NixOS/nixpkgs/blob/88ae8f7d55efa457c95187011eb410d097108445/pkgs/build-support/fetchpatch/default.nix#L22) runs _before_ [`includes` to apply `-i`](https://github.com/NixOS/nixpkgs/blob/88ae8f7d55efa457c95187011eb410d097108445/pkgs/build-support/fetchpatch/default.nix#L37). That means that if you have paths like

```
a/Cabal/Distribution/Simple/Configure.hs
...
a/cabal-install/Distribution/Client/Something.hs
```

and you try to keep only the `Cabal` parts using

```
          stripLen = 2; # strips of `a/Cabal/` (the nix derivation is already built from this subdir)
          includes = ["Cabal/*"];
```

then this won't work, because `stripLen = 2;` will already strip off `a/Cabal` and `a/cabal-install`, so your `includes` won't work and there is no `includes` you could possibly write to achieve the goal.

That would be nice to know ahead of time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48569
