From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash segfaults on 20.03 when entering nix-shell using buildFHSUserEnv and 19.09 nixpkgs
Date: Mon, 08 Feb 2021 09:09:58 +0000
Message-ID: <85972.c774993158@nixpkgs.nixlore.dev>
In-Reply-To: <85972@nixpkgs.nixlore.dev>
References: <85972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85972#issuecomment-774993158
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting similar issues
inside FHS with nearly `master` nixpkgs
```sh
$ ldd /run/current-system/sw/bin/env 
	linux-vdso.so.1 (0x00007fff95feb000)
	librt.so.1 => /usr/lib/librt.so.1 (0x00007f0ed3b49000)
	libacl.so.1 => /nix/store/sp119vxni2z4zhka9pixn419kjh6m456-acl-2.2.53/lib/libacl.so.1 (0x00007f0ed3b3e000)
	libattr.so.1 => /nix/store/cx9gr4v3d06vjid7vgf4f276ybq4hy7d-attr-2.4.48/lib/libattr.so.1 (0x00007f0ed3b36000)
	libcrypto.so.1.1 => /nix/store/3509jqp0dd1ma2705lvgf337fjy9idm6-openssl-1.1.1i/lib/libcrypto.so.1.1 (0x00007f0ed3848000)
	libpthread.so.0 => /usr/lib/libpthread.so.0 (0x00007f0ed3827000)
	libc.so.6 => /usr/lib/libc.so.6 (0x00007f0ed3664000)
	libdl.so.2 => /usr/lib/libdl.so.2 (0x00007f0ed365f000)
	/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/ld-linux-x86-64.so.2 => /nix/store/0i8z84l0mqq8yi7ydsvrzg1lhwjaynyi-glibc_patchd-multi-2.32/lib/ld-linux-x86-64.so.2 (0x00007f0ed3b56000)
	
$ /run/current-system/sw/bin/env --version
/run/current-system/sw/bin/env: symbol lookup error: /usr/lib/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
```
outside FHS
```sh
$  ldd /run/current-system/sw/bin/env
	linux-vdso.so.1 (0x00007ffe01fe0000)
	librt.so.1 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/librt.so.1 (0x00007fcdc9e00000)
	libacl.so.1 => /nix/store/sp119vxni2z4zhka9pixn419kjh6m456-acl-2.2.53/lib/libacl.so.1 (0x00007fcdc9df5000)
	libattr.so.1 => /nix/store/cx9gr4v3d06vjid7vgf4f276ybq4hy7d-attr-2.4.48/lib/libattr.so.1 (0x00007fcdc9ded000)
	libcrypto.so.1.1 => /nix/store/3509jqp0dd1ma2705lvgf337fjy9idm6-openssl-1.1.1i/lib/libcrypto.so.1.1 (0x00007fcdc98fa000)
	libpthread.so.0 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libpthread.so.0 (0x00007fcdc9dcc000)
	libc.so.6 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libc.so.6 (0x00007fcdc973b000)
	libdl.so.2 => /nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/libdl.so.2 (0x00007fcdc9dc5000)
	/nix/store/33idnvrkvfgd5lsx2pwgwwi955adl6sk-glibc-2.31/lib/ld-linux-x86-64.so.2 => /nix/store/7gx4kiv5m0i7d7qkixq2cwzbr10lvxwc-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007fcdc9be8000)

$ $  /run/current-system/sw/bin/env --version
env (GNU coreutils) 8.31
...
```
Note the difference in glibc: 2.27 vs 2.32
