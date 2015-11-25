From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: Add kernel modules for shared folders support
Date: Wed, 25 Nov 2015 06:06:14 +0000
Message-ID: <8004.c159500450@nixpkgs.nixlore.dev>
In-Reply-To: <8004@nixpkgs.nixlore.dev>
References: <8004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8004#issuecomment-159500450
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tested this. The module is available but does not seem to be loaded automatically.

```
[root@dev:~]# lsmod | grep vmhgfs

[root@dev:~]# modprobe vmhgfs
modprobe: FATAL: Module vmhgfs not found.

[root@dev:~]# insmod /nix/store/x8ni1jz6izzpc5mxfr49q8ysrbh4cz4d-open-vm-tools-9.10.0-2476743/lib/modules/3.18.14/fs/vmhgfs/vmhgfs.ko

[root@dev:~]# lsmod | grep vmhgfs
vmhgfs                 44953  0

[root@dev:~]#
```
