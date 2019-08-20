From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: 4.0 -> 6.5
Date: Tue, 20 Aug 2019 12:59:17 +0000
Message-ID: <66736.c523002613@nixpkgs.nixlore.dev>
In-Reply-To: <66736@nixpkgs.nixlore.dev>
References: <66736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66736#issuecomment-523002613
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke Xen build: https://hydra.nixos.org/build/98992176/nixlog/1/tail
```
/nix/store/kjf71zvyb621fp1hd63c8w2w67krmnnj-glusterfs-6.5/include/glusterfs/api/glfs.h:747:1: note: expected 'glfs_io_cbk {aka void (*)(struct glfs_fd *, long int,  struct glfs_stat *, struct glfs_stat *, void *)}' but argument is of type 'void (*)(struct glfs_fd *, ssize_t,  void *) {aka void (*)(struct glfs_fd *, long int,  void *)}'
 glfs_pwritev_async(glfs_fd_t *fd, const struct iovec *iov, int count,
 ^~~~~~~~~~~~~~~~~~
/build/xen-4.8.3/tools/qemu-xen/block/gluster.c:984:33: warning: passing argument 6 of 'glfs_preadv_async' from incompatible pointer type [-Wincompatible-pointer-types]
                                 gluster_finish_aiocb, &acb);
                                 ^~~~~~~~~~~~~~~~~~~~
In file included from /build/xen-4.8.3/tools/qemu-xen/block/gluster.c:11:0:
```
