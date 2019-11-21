From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Thu, 21 Nov 2019 19:46:30 +0000
Message-ID: <73824.c557243285@nixpkgs.nixlore.dev>
In-Reply-To: <73824@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#issuecomment-557243285
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still end up with the non-minimal python in the runtime closure:
```
⇒  du -sh $(nix-store -qR $(nix-build -E "with import <nixpkgs> {}; python3Minimal.withPackages(ps: with ps; [ pystemd ])" -I nixpkgs=$PWD))
29M	/nix/store/xlxiw4rnxx2dksa91fizjzf7jb5nqghc-glibc-2.27
1.4M	/nix/store/b34zjdmq5l8k6rwdykjx55yl9r9isl8k-bash-4.4-p23
64K	/nix/store/5h4mz4l2y4d7p7z2cp0l6d8d5mck7i32-libffi-3.2.1
140K	/nix/store/8wanm00dzn5vlajz1rznbf6dbj8931d6-zlib-1.2.11
316K	/nix/store/dvi67hzkwbq94aa9flqd5qz3n7wf6ip0-expat-2.2.8
356K	/nix/store/l9d2ycm68b007la6aag0qhxlwrdi3hsj-xz-5.2.4
92K	/nix/store/ndgvwzxcf05cg2xfa4443zvz8x9jmirc-bzip2-1.0.6.0.1
23M	/nix/store/gfqc6gjrnw5aha6ba72gpmnzf8y2lx3w-python3-minimal-3.7.5
36K	/nix/store/i8rfylg7gcn29wk9lm4ff8fmdwch6srn-libcap-2.27-lib
748K	/nix/store/fvlkiwdl891w2gimrax1q7jj04zfcbgr-libgpg-error-1.36
1.3M	/nix/store/pg89pi9h91bvqs9mnwm3r8hiapjylig9-libgcrypt-1.8.5
520K	/nix/store/wi4jj6psx4cicii33xc15x2xsxz01j9j-lz4-1.9.1
1.8M	/nix/store/9n9s7vm8d55vwly1l6mjjq27rvlgfp6i-systemd-243-lib
1.3M	/nix/store/bwc7rjzl4iy409vbb6b3gcqbpdgrn7mh-sqlite-3.30.0
4.0M	/nix/store/d86czzx6rlm7la0xi6h6chy78wy755wk-openssl-1.1.1d
728K	/nix/store/smlb4hfh7wha17shddqzl2r2wkf5xjl9-gdbm-1.18.1
12M	/nix/store/yfpiz0n3dykir9r2skbxlvcard9xp275-ncurses-6.1-20190112
408K	/nix/store/z31ch0hlb5bdb4s61lwfq0sw41d7v1h3-readline-6.3p08
66M	/nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5
700K	/nix/store/hnbhb531rb3dlx9ffkzlkf7r4w8crixj-python3.7-pystemd-0.6.0
884K	/nix/store/4idmcca3l0l4yxhja4rhbm2g4xqwdkmb-python3-minimal-3.7.5-env
```
```
nix why-depends --all /nix/store/4idmcca3l0l4yxhja4rhbm2g4xqwdkmb-python3-minimal-3.7.5-env /nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5 | cat
/nix/store/4idmcca3l0l4yxhja4rhbm2g4xqwdkmb-python3-minimal-3.7.5-env
╚═══lib/python3.7/site-packages/pystemd -> /nix/store/hnbhb531rb3dlx9ffkzlkf7r4w8crixj-python3.7-pystemd-0.6.0/lib/python3.7/site-packages/pystemd
    lib/python3.7/site-packages/pystemd-0.6.0.dist-info -> /nix/store/hnbhb531rb3dlx9ffkzlkf7r4w8crixj-python3.7-pystemd-0.6.0/lib/python3.7/site-packages/pystemd-0.6.0.dist-info
    => /nix/store/hnbhb531rb3dlx9ffkzlkf7r4w8crixj-python3.7-pystemd-0.6.0
    ╚═══lib/python3.7/site-packages/pystemd/daemon.cpython-37m-x86_64-linux-gnu.so: …LIBC_2.2.5.GLIBC_2.4./nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib:/nix/store/9n…
        lib/python3.7/site-packages/pystemd/dbusexc.cpython-37m-x86_64-linux-gnu.so: …LIBC_2.2.5.GLIBC_2.4./nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib:/nix/store/9n…
        lib/python3.7/site-packages/pystemd/dbuslib.cpython-37m-x86_64-linux-gnu.so: …D_237.LIBSYSTEMD_221./nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5/lib:/nix/store/9n…
        => /nix/store/drr8qcgiccfc5by09r5zc30flgwh1mbx-python3-3.7.5
```
