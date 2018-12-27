From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 27 Dec 2018 20:24:15 +0000
Message-ID: <46529.c450224885@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-450224885
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JohnAZoidberg To get around the `/bin/sh: vmhgfs-fuse: command not found` problem you can specify the full path to the vmhgfs-fuse binary. So instead of:
```
.host:/ /mnt fuse.vmhgfs-fuse allow_other,uid=1000,gid=1000,auto_unmount,defaults 0 0
```
It needs to be:
```
.host:/ /mnt fuse./run/current-system/sw/bin/vmhgfs-fuse allow_other,uid=1000,gid=1000,auto_unmount,defaults 0 0
