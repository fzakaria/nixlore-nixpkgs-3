From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 10 Dec 2015 12:55:40 +0000
Message-ID: <11156.c163603219@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-163603219
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `runAsRoot` does not know about `export`:

```
with import ../. {};
with dockerTools;

buildImage {
    name = "shadow-basic";

    runAsRoot = ''
      ${shadowSetup}
    '';
}
```

```
$ nix-build
these derivations will be built:
  /nix/store/ka6jpv3n41lxrp1lbc7qaai12211z3xs-docker-layer.drv
  /nix/store/d670hzfpy5kq9pmw0i60s1y2m0flxfgi-runtime-deps.drv
  /nix/store/l4ndcghxf6g76lxyyd6awyay9mppw3mx-shadow-basic-deps.tar.gz.drv
  /nix/store/khnrm6gw570lvcp19c01xlbxp0lshl86-shadow-basic.tar.gz.drv
building path(s) ‘/nix/store/6nmabpmblgj0r0hsd1ii9bxff2pk2pgn-docker-layer’
Formatting '/nix/store/6nmabpmblgj0r0hsd1ii9bxff2pk2pgn-docker-layer/disk-image.qcow2', fmt=qcow2 size=1073741824 encryption=off cluster_size=65536 lazy_refcounts=off refcount_bits=16
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/yfl34z6w8s3c54b9994564alsfggqxwp-vm-run-stage2)
mke2fs 1.42.13 (17-May-2015)
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: 38e0b905-6667-43dd-a9cb-dc63d1dd1e27
Superblock backups stored on blocks: 
    32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Writing superblocks and filesystem accounting information: done

chroot: failed to run command 'export': No such file or directory
[    6.434359] reboot: Power down
builder for ‘/nix/store/ka6jpv3n41lxrp1lbc7qaai12211z3xs-docker-layer.drv’ failed with exit code 127
cannot build derivation ‘/nix/store/khnrm6gw570lvcp19c01xlbxp0lshl86-shadow-basic.tar.gz.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/khnrm6gw570lvcp19c01xlbxp0lshl86-shadow-basic.tar.gz.drv’ failed
```
