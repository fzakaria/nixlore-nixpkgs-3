From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Thu, 11 Oct 2018 20:36:47 +0000
Message-ID: <46529.c429109463@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-429109463
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem.
Mounting with vmhgfs-fuse command works:
`vmhgfs-fuse .host:/ /mnt`

But using the mount command doesn't work (see [here](https://pubs.vmware.com/workstation-9/index.jsp?topic=%2Fcom.vmware.ws.using.doc%2FGUID-AB5C80FE-9B8A-4899-8186-3DB8201B1758.html))
```
$ mount -t vmhgfs-fuse .host:/ /mnt
/bin/sh: vmhgfs-fuse: command not found
```

and adding it to fstab doesn't work either

```
$ cat /etc/fstab
.host:/ /mnt fuse.vmhgfs-fuse allow_other,uid=1000,gid=1000,auto_unmount,defaults 0 0
$ mount /mnt
/bin/sh: vmhgfs-fuse: command not found
```
