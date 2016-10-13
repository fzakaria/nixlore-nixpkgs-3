From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: silver-searcher does not build on macOS Sierra
Date: Thu, 13 Oct 2016 01:33:58 +0000
Message-ID: <19503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19503
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running `nix-env -i silver-searcher` on macOS Sierra gives:
```
Unpacking the bootstrap tools...
236721 blocks
Patching the tools...
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/[
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ar
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/as
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/base64
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/basename
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bash
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/bzip2
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/cat
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/chcon
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/chgrp
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/chmod
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/chown
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/chroot
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/cksum
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/clang-3.6
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/cmp
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/comm
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/cp
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/csplit
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/curl
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/cut
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/date
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/dd
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/df
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/diff
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/diff3
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/dircolors
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/dirname
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/dsymutil
error: install_name_tool: input file: /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/dsymutil is not a Mach-O file
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/du
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/echo
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/env
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/expand
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/expr
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/false
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/find
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/fmt
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/fold
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/gawk
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/grep
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/groups
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/gzip
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/head
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/hostid
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/id
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/install
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/install_name_tool
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/join
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17753 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/kill
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17754 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ld
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17755 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/link
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17756 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ln
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17757 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/logname
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17758 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ls
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17759 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/make
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17760 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/md5sum
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17761 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/mkdir
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17762 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/mkfifo
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17763 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/mknod
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17764 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/mktemp
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17765 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/mv
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17766 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/nice
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17767 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/nl
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17768 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/nm
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17769 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/nohup
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17770 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/nproc
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17771 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/numfmt
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17772 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/od
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17773 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/otool
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17774 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/paste
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17775 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/patch
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17776 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/pr
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17777 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/printenv
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17778 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/printf
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17779 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ptx
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17780 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/pwd
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17781 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/ranlib
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17782 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/readlink
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17783 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/realpath
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17784 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/rm
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17785 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/rmdir
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17786 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sdiff
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17787 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sed
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17788 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/seq
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17789 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sleep
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17790 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sort
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17791 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/split
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17792 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/stat
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17793 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/stdbuf
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17794 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/strip
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17795 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/stty
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17796 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sum
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17797 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/sync
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17798 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tac
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17799 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tail
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17800 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tar
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17801 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tee
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17802 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/test
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17803 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/timeout
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17804 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/touch
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17805 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tr
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17806 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/true
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17807 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/truncate
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17808 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tsort
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17809 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/tty
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17810 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/uname
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17811 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/unexpand
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17812 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/uniq
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17813 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/unlink
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17814 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/uptime
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17815 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/wc
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17816 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/xargs
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17817 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/xz
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17818 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/yes
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 13: 17819 Illegal instruction: 4  install_name_tool -add_rpath $out/lib $i
patching /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/lib/libSystem.dylib
dyld: Library not loaded: @rpath/libc++abi.1.dylib
  Referenced from: /nix/store/7zfs65pb5x0ys4198c9hvmkcb4qzwqyz-bootstrap-tools/bin/otool
  Reason: image not found
/nix/store/1lg26yp6k5waw1i9b17njfdwc1zzgqh8-unpack-bootstrap-tools.sh: line 20: 17825 Illegal instruction: 4  install_name_tool -id "$(dirname $i)/$(basename $id)" $i
builder for ‘/nix/store/02pj2gdgwyh6b6wxnyi5zgxn4kimr6s1-bootstrap-tools.drv’ failed with exit code 132
cannot build derivation ‘/nix/store/ppisy9cyzmkis46q9g1janh24aly9n3p-pcre-8.38.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/mdhvwdm8qmg4jvs5k76sbc2ps9ddiwlg-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jzkwsgy8bi5y4vx6klw72vd02qwpjimg-xz-5.2.2.tar.bz2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/5qwkplz4kygg3m19yss44j36rxxgvrx3-pcre-8.38.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/n6mgy8xbm82qvgyjyj7d01qg7dgg3ly4-xz-5.2.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/hjr55af881ndjs7vh96y6g2pmg49kl3y-silver-searcher-0.32.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/hjr55af881ndjs7vh96y6g2pmg49kl3y-silver-searcher-0.32.0.drv’ failed
```
### Steps to reproduce

`nix-env -i silver-searcher`
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) macOS Sierra 10.12
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03pre93141.e3deccc"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19503
