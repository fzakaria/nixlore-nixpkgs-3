From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos containers: containers/*/var/empty not removable, even by root
Date: Wed, 12 Jun 2019 08:48:08 +0000
Message-ID: <63028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63028
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I played around with nixos-containers and want to remove it now.

```
[root@ethmoid:~]# rm -rf /var/lib/containers
rm: cannot remove '/var/lib/containers/target0/var/empty': Operation not permitted

[root@ethmoid:~]# rmdir /var/lib/containers/target0/var/empty/
rmdir: failed to remove '/var/lib/containers/target0/var/empty/': Operation not permitted

[root@ethmoid:~]# stat /var/lib/containers/target0/var/empty
  File: /var/lib/containers/target0/var/empty
  Size: 4096      	Blocks: 8          IO Block: 4096   directory
Device: fe00h/65024d	Inode: 19923225    Links: 2
Access: (0555/dr-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
Access: 2019-05-27 20:13:10.248103372 +0200
Modify: 2019-05-27 20:13:10.248103372 +0200
Change: 2019-05-28 21:02:26.399695454 +0200
 Birth: -
```
Even root is not allowed to write!

```
[root@ethmoid:~]# nixos-container destroy target0

[root@ethmoid:~]# chmod +w /var/lib/containers/target0/var/empty
chmod: changing permissions of '/var/lib/containers/target0/var/empty': Operation not permitted

[root@ethmoid:~]# chattr -i /var/lib/containers/target0/var/empty

[root@ethmoid:~]# rm -rf /var/lib/containers

[root@ethmoid:~]# ll /var/lib/containers/target0/var/empty
ls: cannot access '/var/lib/containers/target0/var/empty': No such file or directory
```

It seems the immutable bit was set.

```
[root@targets-host2:~]# lsattr -d /var/lib/containers/target1/var/empty/
----i---------e---- /var/lib/containers/target1/var/empty/
```

Does that makes sense or can we prevent it from happening?

### Steps to reproduce

1. create nixos containerhttps://nixos.org/nixos/manual/index.html#ch-containers
1. remove container
1. try to remove all state

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.49, NixOS, 19.03.172866.4649b6ef4b5 (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172866.4649b6ef4b5, nixos-hardware, nixos-unstable-19.09pre182429.98e3b90b6c8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63028
