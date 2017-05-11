From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix unusable from within a nix-shell
Date: Thu, 11 May 2017 21:23:26 +0000
Message-ID: <25717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25717
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
cabal2nix uses nix-prefetch-url which is unusable within a shell (or inside runCommand if we're doing something gross)

```
[nix-shell:~/programming/alphasheets/nix]$ cabal2nix https://github.com/qrilka/xlsx.git
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
Initialized empty Git repository in /run/user/1000/git-checkout-tmp-v8NioZ1R/xlsx/.git/
remote: Counting objects: 63, done.
remote: Compressing objects: 100% (58/58), done.
remote: Total 63 (delta 1), reused 22 (delta 0), pack-reused 0
Unpacking objects: 100% (63/63), done.
From https://github.com/qrilka/xlsx
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...
error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied
abort: HTTP Error 406: Not Acceptable

^Csvn: E200015: Caught signal
failed to open trace file: [Errno 2] No such file or directory: ':/.bzr.log'
Not checking SSL certificate for github.com.
bzr: ERROR: Not a branch: "https://github.com/qrilka/xlsx.git/".
*** f
```


### Steps to reproduce
Seen above


## Technical details
```
{
  "owner": "NixOS",
  "repo": "nixpkgs-channels",
  "rev": "09c91f5fea73746c2ea85b37834e7ec450923d18",
  "sha256": "1gxcz8hcq57b1gra91skqhcw2h9ifq9y3bgibhykfmszf0wmjsjv"
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25717
