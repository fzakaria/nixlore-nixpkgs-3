From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: markBrokenVersion results in misleading error location message
Date: Fri, 25 Oct 2019 17:52:44 +0000
Message-ID: <71994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71994
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

For example https://github.com/NixOS/nixpkgs/blob/50208ab5b93e6d1965920b07544dd7871233e6f4/pkgs/development/haskell-modules/configuration-ghc-8.8.x.nix#L127 has

```
haskell-src = markBrokenVersion "1.0.3.0" super.haskell-src;
```

but when evaluated, the error is:

```
error: Package ‘haskell-src-1.0.3.0’ in .../nixpkgs/pkgs/development/haskell-modules/hackage-packages.nix:109711 is marked as broken, refusing to evaluate.
```

which is in a completely different file.

The user is very confused because the file indicated does not contain `broken = true` at all.

We should improve the location somehow.

## Technical details

On top of nixpkgs commit c7e1fde9dc0fa17fb09301f8db352bec7e54fac0

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71994
