From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: command-not-found is missing programs.sqlite
Date: Mon, 25 Apr 2016 19:35:55 +0000
Message-ID: <14987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14987
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I think this problem has appeared relatively recently.
### Steps to reproduce

``` bash
$ nix-channel --list
nixos https://nixos.org/channels/nixos-unstable
$ cat /nix/var/nix/profiles/per-user/root/channels/nixos/.git-revision 
32b7b0009f168cb7e020d297c2f336ef352e9ec1
$ command-not-found tar
DBI connect('dbname=/nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite','',...) failed: unable to open database file at /run/current-system/sw/bin/command-not-found line 13.
```
## Technical details
- System: 16.09.git.48c3ea7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09.git.48c3ea7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14987
