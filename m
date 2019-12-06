From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.btrfs-progs fails to build
Date: Fri, 06 Dec 2019 21:56:51 +0000
Message-ID: <50925.c562751619@nixpkgs.nixlore.dev>
In-Reply-To: <50925@nixpkgs.nixlore.dev>
References: <50925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50925#issuecomment-562751619
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This got further by now - it's now failing here:

```
config.status: creating config.h

        btrfs-progs v5.3.1

        prefix:             /nix/store/svm0v31chiv7l3vd4bsl28m3ka1hjkpn-btrfs-progs-5.3.1-armv7l-unknown-linux-gnueabihf
        exec prefix:        ${prefix}

        bindir:             ${exec_prefix}/bin
        libdir:             ${exec_prefix}/lib
        includedir:         ${prefix}/include

        compiler:           armv7l-unknown-linux-gnueabihf-gcc
        cflags:             -g -O2 -Wall -D_FORTIFY_SOURCE=2
        ldflags:

        programs:           yes
        shared libraries:   yes
        static libraries:   no
        documentation:      yes
        doc generator:      asciidoc
        backtrace support:  yes
        btrfs-convert:      yes (ext2)
        btrfs-restore zstd: yes
        Python bindings:    yes
        Python interpreter: /nix/store/c2n0xp0j3nacr1l17lmrdzwp16ljsvll-python3-3.7.5/bin/python

        Type 'make' to compile.

building
build flags: SHELL=/nix/store/jg730c9crhf06bf800jyv85cmq0n285k-bash-4.4-p23/bin/bash
    [CC]     btrfs.o
    [CC]     dir-item.o
    [CC]     inode-map.o
    [CC]     qgroup.o
    [CC]     kernel-lib/list_sort.o
    [CC]     props.o
    [CC]     kernel-shared/ulist.o
    [CC]     check/qgroup-verify.o
    [CC]     backref.o
    [CC]     common/string-table.o
    [CC]     common/task-utils.o
    [CC]     inode.o
    [CC]     file.o
    [CC]     find-root.o
    [CC]     common/help.o
    [CC]     send-dump.o
    [CC]     common/fsfeatures.o
    [CC]     common/format-output.o
    [CC]     common/device-utils.o
    [CC]     cmds/subvolume.o
    [CC]     cmds/filesystem.o
    [CC]     cmds/device.o
    [CC]     cmds/scrub.o
    [CC]     cmds/inspect.o
    [CC]     cmds/balance.o
    [CC]     cmds/send.o
    [CC]     cmds/receive.o
    [CC]     cmds/quota.o
    [CC]     cmds/qgroup.o
    [CC]     cmds/replace.o
    [CC]     check/main.o
    [CC]     cmds/restore.o
    [CC]     cmds/rescue.o
    [CC]     cmds/rescue-chunk-recover.o
    [CC]     cmds/rescue-super-recover.o
    [CC]     cmds/property.o
    [CC]     cmds/filesystem-usage.o
    [CC]     cmds/inspect-dump-tree.o
    [CC]     cmds/inspect-dump-super.o
    [CC]     cmds/inspect-tree-stats.o
    [CC]     cmds/filesystem-du.o
    [CC]     mkfs/common.o
    [CC]     check/mode-common.o
    [CC]     check/mode-lowmem.o
    [CC]     send-stream.o
    [CC]     send-utils.o
    [CC]     kernel-lib/rbtree.o
    [CC]     btrfs-list.o
    [CC]     kernel-lib/radix-tree.o
    [CC]     extent-cache.o
    [CC]     extent_io.o
    [CC]     kernel-lib/crc32c.o
    [CC]     common/messages.o
    [CC]     uuid-tree.o
    [CC]     utils-lib.o
    [CC]     common/rbtree-utils.o
    [CC]     ctree.o
    [CC]     disk-io.o
    [CC]     extent-tree.o
    [CC]     delayed-ref.o
    [CC]     print-tree.o
    [CC]     free-space-cache.o
    [CC]     root-tree.o
    [CC]     volumes.o
    [CC]     transaction.o
    [CC]     free-space-tree.o
    [CC]     repair.o
    [CC]     inode-item.o
    [CC]     file-item.o
    [CC]     kernel-lib/raid56.o
    [CC]     kernel-lib/tables.o
    [CC]     common/device-scan.o
    [CC]     common/path-utils.o
    [CC]     common/utils.o
    [CC]     libbtrfsutil/subvolume.o
    [CC]     libbtrfsutil/stubs.o
    [AR]     libbtrfs.a
    [CC]     libbtrfsutil/errors.o
    [CC]     libbtrfsutil/filesystem.o
    [CC]     libbtrfsutil/qgroup.o
    [AR]     libbtrfsutil.a
    [LD]     btrfs
    [CC]     mkfs/main.o
    [CC]     mkfs/rootdir.o
    [LD]     mkfs.btrfs
    [CC]     btrfs-map-logical.o
    [LD]     btrfs-map-logical
    [CC]     image/main.o
    [CC]     image/sanitize.o
    [LD]     btrfs-image
    [CC]     btrfs-find-root.o
    [LD]     btrfs-find-root
    [CC]     btrfstune.o
    [LD]     btrfstune
    [CC]     btrfs-select-super.o
    [LD]     btrfs-select-super
    [CC]     convert/main.o
    [CC]     convert/common.o
    [CC]     convert/source-fs.o
    [CC]     convert/source-ext2.o
    [CC]     convert/source-reiserfs.o
    [LD]     btrfs-convert
    [LN]     btrfsck
    [CC]     btrfs-corrupt-block.o
    [LD]     btrfs-corrupt-block
    [LD]     libbtrfs.so.0.1
    [LD]     libbtrfsutil.so.1.1.1
    [LN]     libbtrfs.so.0
    [LN]     libbtrfs.so
    [LN]     libbtrfsutil.so.1
    [LN]     libbtrfsutil.so
Making all in Documentation
    [ASCII]  btrfs-ioctl.xml
    [XMLTO]  btrfs-ioctl.3
    [ASCII]  btrfs-man5.xml
    [XMLTO]  btrfs-man5.5
rm btrfs-man5.xml btrfs-ioctl.xml
    [PY]     libbtrfsutil
In file included from /nix/store/c2n0xp0j3nacr1l17lmrdzwp16ljsvll-python3-3.7.5/include/python3.7m/Python.h:63,
                 from btrfsutilpy.h:27,
                 from error.c:20:
/nix/store/c2n0xp0j3nacr1l17lmrdzwp16ljsvll-python3-3.7.5/include/python3.7m/pyport.h:699:2: error: #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
 #error "LONG_BIT definition appears wrong for platform (bad gcc/glibc config?)."
  ^~~~~
error: command 'armv7l-unknown-linux-gnueabihf-gcc' failed with exit status 1
make: *** [Makefile:485: libbtrfsutil_python] Error 1
builder for '/nix/store/58gap3r2886bdpcprhnjbxxc9r9iivg1-btrfs-progs-5.3.1-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
cannot build derivation '/nix/store/li0r3iffiyxmz1bw40rdmfr85bg13fpn-force-path.patch.drv': 1 dependencies couldn't be built
```
