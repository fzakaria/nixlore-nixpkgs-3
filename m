From: "ftrvxmtrx" <ftrvxmtrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchgitLocal uses an incorrect way to get the git directory
Date: Sat, 07 Nov 2015 20:18:31 +0000
Message-ID: <10873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10873
X-GitHub-Login: ftrvxmtrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/commit/72660409f5b27f095ee1a355e0577bc406d914b0#diff-c7bec12494f11831828500ff286831d8R13

The `ROOT=...` logic _should_ work for most of the repos, but not for submodules, which have `.git` as a file with a `gitdir` parameter pointing somewhere else.
I propose to change the above logic to something like:

```
gitdir=$(git rev-parse --git-dir)

cp $gitdir/index $gitdir/index-user
...
```

The other problem is that it's _still_ not enough to make `nix-build -A my-subpackage` work again, for example:

```
cp: cannot create regular file '/home/..../.git/modules/my-submodule/index-user': Permission denied
```

Until this is fixed I have to put an old version of `fetchgitLocal` into my projects with submodules as Nix packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10873
