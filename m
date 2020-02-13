From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-git derivation does not pull all the necessary dependencies
Date: Thu, 13 Feb 2020 02:09:38 +0000
Message-ID: <79968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79968
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The derivation for nix-prefetch-git does not properly specify all the dependencies it requires to run. Namely, at least `awk` is missing.

**To Reproduce**
```
$ PATH= $(which nix) run -f '<nixpkgs>' nix-prefetch-git -c nix-prefetch-git --fetch-submodules https://github.com/githubtraining/example-dependency
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-jRmv6W3w/example-dependency/.git/
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (7/7), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 7 (delta 0), reused 6 (delta 0), pack-reused 0
Unpacking objects: 100% (7/7), 1.08 KiB | 1.08 MiB/s, done.
From https://github.com/githubtraining/example-dependency
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
Submodule 'js' (https://github.com/githubtraining/example-submodule.git) registered for path 'js'
/nix/store/0ddl3hxhkyvrxsi1zx4dfd6sj3bppj4x-nix-prefetch-git/bin/.nix-prefetch-git-wrapped: line 188: awk: command not found

```
**Expected behavior**
It should work in a clean environment.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0, NixOS, 20.03pre202933.bbeed8b9e7e (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre212209.eee784a1bb6"`
 - channels(nagisa): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79968
