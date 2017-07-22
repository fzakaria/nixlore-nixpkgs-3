From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ecryptfs: mount: No such file or directory
Date: Sat, 22 Jul 2017 22:19:18 +0000
Message-ID: <27574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27574
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`ecryptfs-mount-private` and `mount.ecryptfs_private` fail with
```.console
$ mount.ecryptfs_private
mount: No such file or directory
```
I'm not sure if that means it can't find `mount`, or if `mount` can't find some file, and I can't `strace` the error to see what file is missing because it is a setuid binary. (I think it's the former?)

CC: @obadz (ecryptfs maintainer)

## Technical details

* System: `17.09.git.f21f759f5e (Hummingbird)`
* Nix version: `nix-env (Nix) 1.11.12`
* Nixpkgs version: `"17.09.git.f21f759f5e"`
* Sandboxing enabled: `build-use-sandbox = true`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27574
