From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Sat, 11 Apr 2026 05:31:42 +0000
Message-ID: <76671.c4228269281@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-4228269281
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
I have no idea how but with NixOS Unstable in 2025-02 I managed to get a NFS mount working without boot.supportedFilesystems = [ "nfs" ];
```

NFS only needs rpcbind and rpcstatd is some situations. Disclaimer: I am not an NFS expert.

NFSv3 relies on rpcstatd for locking, but NFSv4 does its own locking. https://manpages.debian.org/unstable/nfs-common/nfs.5.en.html#Using_file_locks_with_NFS

NFS relies on rpcbind as part of version negotiation, but if you set `vers=4.2` (or `nfsvers=4.2`), it needn't do a negotiation.

So this will work out-the-box against NFSv4.2 servers:

```
$ sudo mount -t nfs -o nfsvers=4.2 foo:/export/bar /path/to/mount/point
```

(You might also need `addr=1.2.3.4`, not sure about that.)

This should be documented in the NixOS manual. I suggest keeping it simple and just suggesting to `boot.supportedFilesystems = [ "nfs" ];` if you want any adhoc mounting of NFS.
