From: "tad-lispy" <tad-lispy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running LXD > 2.3 on NixOS
Date: Mon, 07 Aug 2017 15:56:04 +0000
Message-ID: <27967.c320703749@nixpkgs.nixlore.dev>
In-Reply-To: <27967@nixpkgs.nixlore.dev>
References: <27967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27967#issuecomment-320703749
X-GitHub-Login: tad-lispy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was definitely caused by older version of server. Seems like I've made some mess with my Nix channels (still learning basics of Nix and NixOS).

After some struggle I removed all chanels and added back only unstable:

```
# nix-channel --add https://nixos.org/channels/nixos-unstable
# nix-channel --add https://nixos.org/channels/nixpkgs-unstable
```

Then I removed the bridge network and LXC configuration from `configuration.nix` and rebuilt with upgrade option to get packages from new channels:

```
# nixos-rebuild switch --upgrade
```

Unfortunately I still was not quite there yet:

```
# lxd init
Do you want to configure a new storage pool (yes/no) [default=yes]? yes
Name of the new storage pool [default=default]: default-zsh
Name of the storage backend to use (dir, lvm, zfs) [default=zfs]: zfs
Create a new ZFS pool (yes/no) [default=yes]? yes
Would you like to use an existing block device (yes/no) [default=no]? no
Size in GB of the new loop device (1GB minimum) [default=22GB]: 22GB
Would you like LXD to be available over the network (yes/no) [default=no]? no
Would you like stale cached images to be updated automatically (yes/no) [default=yes]? yes
Would you like to create a new network bridge (yes/no) [default=yes]? yes
What should the new bridge be called [default=lxdbr0]? lxdbr0
What IPv4 address should be used (CIDR subnet notation, “auto” or “none”) [default=auto]? auto
What IPv6 address should be used (CIDR subnet notation, “auto” or “none”) [default=auto]? auto
error: Device already exists: eth0
```

I suppose that there are some fragments of configuration created while I was messing around and trying to make it work. What was confusing was that output of `lxc network list` showed only my physical network. I was trying to detach it from default profile without success:

```
$ lxc network list
+--------+----------+---------+-------------+---------+
|  NAME  |   TYPE   | MANAGED | DESCRIPTION | USED BY |
+--------+----------+---------+-------------+---------+
| wlp3s0 | physical | NO      |             | 0       | 
+--------+----------+---------+-------------+---------+

$ lxc network detach-profile wlp3s0 default
error: No device found for this network 
```

I recovered from this (again thanks to @stgraber and his relentless work) by inspecting `default` profile and realizing that `lxdbr0` was attached to `eth0` (despite this network not actually existing in my host). What resolved the problem was:

```
$ lxc profile show default
config:
  raw.lxc: lxc.aa_allow_incomplete=1
description: Default LXD profile
devices:
  eth0:
    name: eth0
    nictype: bridged
    parent: lxdbr0
    type: nic
  lxdbr0:
    nictype: bridged
    parent: lxdbr0
    type: nic
  root:
    path: /
    pool: default
    type: disk
name: default
used_by: []

$ lxc network detach-profile lxdbr0 default eth0
```

Next problem is that there is a `default` storage pool (with `dir` backend) also attached to `default` profile. I'm not sure how to delete it, so instead I've tried to setup second ZFS pool. This failed with following message:

```
# sudo lxd init
Do you want to configure a new storage pool (yes/no) [default=yes]?
Name of the new storage pool [default=default]: default-zfs
Name of the storage backend to use (dir, lvm, zfs) [default=zfs]:
Create a new ZFS pool (yes/no) [default=yes]?
Would you like to use an existing block device (yes/no) [default=no]?
Size in GB of the new loop device (1GB minimum) [default=22GB]:
...
error: the "zfs" tool is not enabled 
```

I do have `zfs` command available in my path.

For now I worked around this by keeping existing `default` (directory backed) storage pool. 

Other than ZFS storage pool everything seems to be working.
