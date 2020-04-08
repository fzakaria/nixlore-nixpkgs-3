From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doc: Clearify filesystem support
Date: Wed, 08 Apr 2020 14:37:45 +0000
Message-ID: <84722.c610997232@nixpkgs.nixlore.dev>
In-Reply-To: <84722@nixpkgs.nixlore.dev>
References: <84722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84722#issuecomment-610997232
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The instructions don't work with btrfs. So say "example instructions for ext4, other fs might differ slightly"

```
[root@nixos:~]# mkfs.btrfs -L nixos /dev/sda1 -f
btrfs-progs v5.2.1 
See http://btrfs.wiki.kernel.org for more information.

Detected a SSD, turning off metadata duplication.  Mkfs with -m dup if you want to force metadata duplication.
Label:              nixos
UUID:               b4dc1e38-69bc-47db-86af-29702a83b6ca
Node size:          16384
Sector size:        4096
Filesystem size:    66.03GiB
Block group profiles:
  Data:             single            8.00MiB
  Metadata:         single            8.00MiB
  System:           single            4.00MiB
SSD detected:       yes
Incompat features:  extref, skinny-metadata
Number of devices:  1
Devices:
   ID        SIZE  PATH
    1    66.03GiB  /dev/sda1
```

label is shown there, but can't be used

```
[root@nixos:~]# ll /dev/disk/by-uuid/
1234-5678                             19256dd7-44fe-4a6a-938c-665c8fc50ab0  1970-01-01-00-00-01-00                F901-760B
```

so do:

`[root@nixos:~]# mount /dev/sda1 /mnt`
