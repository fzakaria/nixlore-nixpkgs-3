From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Only run NFS version 4 (and not others)
Date: Sat, 23 Apr 2016 15:20:09 +0000
Message-ID: <14930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14930
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, this means that version 3 is also supported, which is undesirable. 

```
    100000    4   tcp    111  portmapper
    100000    3   tcp    111  portmapper
    100000    2   tcp    111  portmapper
    100000    4   udp    111  portmapper
    100000    3   udp    111  portmapper
    100000    2   udp    111  portmapper
    100005    1   udp  56659  mountd
    100005    1   tcp  49345  mountd
    100005    2   udp  35105  mountd
    100005    2   tcp  55931  mountd
    100005    3   udp  59171  mountd
    100005    3   tcp  36782  mountd
    100003    3   tcp   2049  nfs
    100003    4   tcp   2049  nfs
    100227    3   tcp   2049  nfs_acl
    100003    3   udp   2049  nfs
    100003    4   udp   2049  nfs
    100227    3   udp   2049  nfs_acl
    100021    1   udp  56207  nlockmgr
    100021    3   udp  56207  nlockmgr
    100021    4   udp  56207  nlockmgr
    100021    1   tcp  46090  nlockmgr
    100021    3   tcp  46090  nlockmgr
    100021    4   tcp  46090  nlockmgr
    100024    1   udp  45555  status
    100024    1   tcp  43373  status
```

`16.03.616.4ac4b35 (Emu)`

How can that be configured?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14930
