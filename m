From: "vpayno" <vpayno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.openafs: sign kernel module
Date: Tue, 22 Dec 2026 04:41:40 +0000
Message-ID: <605838.c7937347053@nixpkgs.nixlore.dev>
In-Reply-To: <605838@nixpkgs.nixlore.dev>
References: <605838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605838#issuecomment-7937347053
X-GitHub-Login: vpayno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 605838`
Commit: `a943e0e462ff984a4b8ff4ae0c9107a107cabc9f`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- linuxPackages_latest.openafs (linuxKernel.packages.linux_7_4.openafs, linuxPackages_latest.openafs_1_8)

  ✅ 8 packages built:

- linuxKernel.packages.linux_6_1.openafs (linuxKernel.packages.linux_6_1.openafs_1_8)
- linuxKernel.packages.linux_6_12.openafs (linuxKernel.packages.linux_6_12.openafs_1_8)
- linuxPackages.openafs (linuxKernel.packages.linux_6_18.openafs, linuxPackages.openafs_1_8)
- linuxKernel.packages.linux_6_6.openafs (linuxKernel.packages.linux_6_6.openafs_1_8)
- linuxKernel.packages.linux_7_3.openafs (linuxKernel.packages.linux_7_3.openafs_1_8)
- linuxPackages_xanmod.openafs (linuxKernel.packages.linux_xanmod.openafs, linuxPackages_xanmod.openafs_1_8)
- linuxPackages_xanmod_latest.openafs (linuxKernel.packages.linux_xanmod_latest.openafs, linuxPackages_xanmod_latest.openafs_1_8, linuxPackages_xanmod_stable.openafs, linuxPackages_xanmod_stable.openafs_1_8)
- linuxPackages_zen.openafs (linuxKernel.packages.linux_zen.openafs, linuxPackages_zen.openafs_1_8)

---

linuxPackages_latest.openafs
<pre>/build/openafs-1.8.17/src/afs/LINUX/osi_compat.h: In function &#x27;afs_setattr_prepare&#x27;:
/build/openafs-1.8.17/src/afs/LINUX/osi_compat.h:802:12: error: implicit declaration of function &#x27;inode_change_ok&#x27; [-Wimplicit-function-declaration]
  802 |     return inode_change_ok(dp-&gt;d_inode, newattrs);
      |            ^~~~~~~~~~~~~~~
make[8]: *** [/nix/store/pfiavidmmm9nzrv3c49snbkqj967cj36-linux-7.4-dev/lib/modules/7.4.0/source/scripts/Makefile.build:290: rx_kmutex.o] Error 1
make[7]: *** [/nix/store/pfiavidmmm9nzrv3c49snbkqj967cj36-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:2247: .] Error 2
make[6]: *** [/nix/store/pfiavidmmm9nzrv3c49snbkqj967cj36-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
make[6]: Leaving directory &#x27;/build/openafs-1.8.17/src/libafs/MODLOAD-7.4.0-MP&#x27;
make[5]: *** [/nix/store/pfiavidmmm9nzrv3c49snbkqj967cj36-linux-7.4-dev/lib/modules/7.4.0/source/Makefile:248: __sub-make] Error 2
make[5]: Leaving directory &#x27;/nix/store/pfiavidmmm9nzrv3c49snbkqj967cj36-linux-7.4-dev/lib/modules/7.4.0/build&#x27;
FAILURE: make exit code 2
make[4]: *** [Makefile.afs:285: libafs.ko] Error 1
make[4]: Leaving directory &#x27;/build/openafs-1.8.17/src/libafs/MODLOAD-7.4.0-MP&#x27;
make[3]: *** [Makefile:190: linux_compdirs] Error 2
make[3]: Leaving directory &#x27;/build/openafs-1.8.17/src/libafs&#x27;
make[2]: *** [Makefile:463: libafs] Error 2
make[2]: Leaving directory &#x27;/build/openafs-1.8.17&#x27;
make[1]: *** [Makefile:650: build] Error 2
make[1]: Leaving directory &#x27;/build/openafs-1.8.17&#x27;
make: *** [Makefile:38: only_libafs] Error 2</pre>
