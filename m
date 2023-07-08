From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Sat, 08 Jul 2023 14:56:12 +0000
Message-ID: <46529.c1627369565@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-1627369565
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I have similar problem with fuse.ceph 

```
# mount none /storage/shared -t fuse.ceph -o ceph.id=shared,ceph.client_mountpoint=/services/shared,ceph.conf=/var/keys/ceph_shared,_netdev,defaults

2023-07-08T14:45:20.947+0000 7f490c1f4240 -1 init, newargv = 0x5586aeb9e9e0 newargc=17
ceph-fuse[23200]: starting ceph client
ceph-fuse[23200]: starting fuse
sh: line 1: mount: command not found

```

So as you can see, main problem `mount: command not found`. so if I use @JohnAZoidberg hack issue persist with one major difference
>   fsType = "fuse./run/current-system/sw/bin/vmhgfs-fuse";

```
# mount none /storage/shared -t fuse./run/current-system/sw/bin/ceph -o ceph./run/current-system/sw/bin/id=shared,ceph.client_mountpoint=/services/shared,ceph.conf=/var/keys/ceph_shared,_netdev,defaults

2023-07-08T14:48:38.447+0000 7fad5dc0a6c0 -1 auth: unable to find a keyring on /etc/ceph/ceph.client.admin.keyring,/etc/ceph/ceph.keyring,/etc/ceph/keyring,/etc/ceph/keyring.bin: (2) No such file or directory
2023-07-08T14:48:38.447+0000 7fad5dc0a6c0 -1 AuthRegistry(0x7fad58063798) no keyring found at /etc/ceph/ceph.client.admin.keyring,/etc/ceph/ceph.keyring,/etc/ceph/keyring,/etc/ceph/keyring.bin, disabling cephx
2023-07-08T14:48:38.447+0000 7fad5dc0a6c0 -1 auth: unable to find a keyring on /etc/ceph/ceph.client.admin.keyring,/etc/ceph/ceph.keyring,/etc/ceph/keyring,/etc/ceph/keyring.bin: (2) No such file or directory
2023-07-08T14:48:38.447+0000 7fad5dc0a6c0 -1 AuthRegistry(0x7fad5dc08dd0) no keyring found at /etc/ceph/ceph.client.admin.keyring,/etc/ceph/ceph.keyring,/etc/ceph/keyring,/etc/ceph/keyring.bin, disabling cephx
2023-07-08T14:48:38.447+0000 7fad577fe6c0 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [1]
2023-07-08T14:48:38.447+0000 7fad57fff6c0 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [1]
2023-07-08T14:48:41.447+0000 7fad577fe6c0 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [1]
2023-07-08T14:48:41.447+0000 7fad56ffd6c0 -1 monclient(hunting): handle_auth_bad_method server allowed_methods [2] but i only support [1]
^C
Cluster connection aborted
```

It ignores what would be correct mount parameters and try to use default ones

So I see 2 ways how it should be resolved:
1. Pass mount parameters somehow differently so ceph would see them
2. Show ceph mount binary???

@JohnAZoidberg do you or anyone have ideas about my issue?
