From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove unreferenced files
Date: Thu, 13 Aug 2015 16:38:13 +0000
Message-ID: <9237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9237
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit removes files that are not referenced in nixpkgs anymore. I
have created this list by finding potential candidates using

```
find nixpkgs/pkgs -type d -links 2 | parallel -N 1 'out=`grep -L {}  top-level/all-packages.nix`;  test -n "$out" && echo  {}'
```

and have then searched for those candidates with grep in whole nixpkgs. However I am not sure if it really makes sense to remove all of those, e.g. `pkgs/applications/misc/hello/ex-1`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9237
base-commit: e42786f1ba838152f12a1f68fb36a88a9bc5936f
