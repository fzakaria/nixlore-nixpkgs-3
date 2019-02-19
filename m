From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl`
Date: Tue, 19 Feb 2019 21:16:50 +0000
Message-ID: <56067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56067
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What?

This kills top-level `fetchurlBoot` attribute and isolates rest of the uses to `stdenv`, normal `fetchurl` and one Darwin reference I don't touch because I can't test it.

Note that this change _is_ a noop for `nix-env -qaP --out-path` diff. `nix-env -qaP --drv-path` diff is huge because everything that depends on curl itself and anything curl itself depends on will evaluate to new derivations. I.e. this changes a lot of .drvs but does zero rebuilds.

Stuff referencing `pkgsCross` works as before, so I declare this not breaking anything. Before rebase I was running on top of this for 3 months or so.

# Why?

`fetchurlBoot` got in the way of clean breaking of dependency cycles for my `doCheckByDefault` thingy (#39464), I got pissed and (mostly) killed it.

# `git log`

- treewide: assemble all `fetchurlBoot` uses in overrides to `fetchurl` itself

  The only outside-curl uses of `fetchurlBoot` left are `stdenv`
  and `apple-source-releases`. The latter one can probably be removed
  too, but I can't test it.

  Pros:

  - Aggregates all behind-the-scenes insanity in a single place.

  Cons:

  - At the cost of 10 more derivations (but 0 new outpaths).

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP --out-path` diffs

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

/cc @Ericson2314 @matthewbauer @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56067
base-commit: e0a927556b9655c7feaa73af8b10f01751a24060
