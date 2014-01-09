From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgit: fails when a submodule is not a uri but relative path
Date: Thu, 09 Jan 2014 21:26:42 +0000
Message-ID: <1481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1481
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reproduce:

```
nix-prefetch-git https://git.gnome.org/browse/gitg
Initialized empty Git repository in /tmp/git-checkout-tmp-29838/git-export/.git/
remote: Counting objects: 229, done.
remote: Compressing objects: 100% (223/223), done.
remote: Total 229 (delta 52), reused 10 (delta 0)
Receiving objects: 100% (229/229), 449.71 KiB | 80.00 KiB/s, done.
Resolving deltas: 100% (52/52), done.
From https://git.gnome.org/browse/gitg
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'libgd' (https://git.gnome.org/browse/libgd) registered for path 'libgd'
Initialized empty Git repository in /tmp/git-checkout-tmp-29838/git-export/libgd/.git/
fatal: reference is not a tree: 0a9a80e4d38cd9a9e75e5438c7585d765689065f
Unable to checkout 0a9a80e4d38cd9a9e75e5438c7585d765689065f from ../libgd.
```

We don't use `git submodule init && git submodule update --recursive` to save bandwidth. We'd need to further enhance current function to get around that or just use the git api.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1481
