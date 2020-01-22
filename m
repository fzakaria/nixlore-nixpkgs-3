From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] enum4linux: init at 0.8.9
Date: Wed, 22 Jan 2020 18:10:49 +0000
Message-ID: <78311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78311
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
enum4linux is a perl script for smb enumeration.
Basically it is a wrapper script around rpcclient, net, nmblookup and smbclient (those are provided by the smbclient package as far as I can see).
It also ships as package for Kali Linux.

###### Things done

This is my first package - so I am pretty sure that there are a lot of enhancements possible.

Successfully build/installed on Ubuntu18.04 via:
```
$ nix-env -f $NIXPKGS -iA enum4linux
```
After installation I could successfully run `enum4linux`. I do have `smbclient` installed through nixpkgs, which provides the underlying tools that are used by `enum4linux`.
Ideally, `samba` and `perl` are added as a runtime dependency, but I am not sure if I am doing that properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78311
base-commit: 8cd9059f9ef4a0e37695219614ea242d0a94b959
