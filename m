From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell's refined library is marked as broken
Date: Thu, 26 Mar 2020 19:18:45 +0000
Message-ID: <83445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83445
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Haskell's library `refined` is mistakenly marked as broken on the unstable channel, release `1fe82110feb`. If I add `allowBroken = true;`, it builds without any issues.

**To Reproduce**

Steps to reproduce the behavior:

1. `git clone git@github.com:gvolpe/shopping-cart-haskell.git`
2. `nix-shell`

https://github.com/gvolpe/shopping-cart-haskell

**Expected behavior**

The Nix shell is successfully created with all its dependencies.

**Metadata**

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-40-generic, Ubuntu, 19.10 (Eoan Ermine)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(gvolpe): `"nixpkgs-20.09pre214374.1fe82110feb"`
 - nixpkgs: `/home/gvolpe/.nix-defexpr/channels/nixpkgs`
```

I'd be happy to put up a PR to get this done if I get some help (never done this before).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83445
