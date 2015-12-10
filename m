From: "couchemar" <couchemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Thu, 10 Dec 2015 13:13:27 +0000
Message-ID: <11156.c163610819@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-163610819
X-GitHub-Login: couchemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman still error...

```
$ cat default.nix 
with import ../. {};
with dockerTools;

buildImage {
    name = "shadow-basic";

    runAsRoot = ''
      #!/bin/sh
      ${shadowSetup}
    '';
}
```

```
$ nix-build
these derivations will be built:
  /nix/store/2s97hmi0x61mdl4mv1kh1kckxv4p5rqx-docker-layer.drv
  /nix/store/mfakz29ymvdhcklpzdsb6rqx3c68wvj4-runtime-deps.drv
  /nix/store/s14lds43pa7gvvm32pbbz03x1bc0nzxq-shadow-basic-deps.tar.gz.drv
  /nix/store/jx7bs22w4fnamm71nb7bcw27g9g3ampm-shadow-basic.tar.gz.drv
building path(s) ‘/nix/store/2kkfz3nczbsrqayp11l58k1jsjy47jk1-docker-layer’
Formatting '/nix/store/2kkfz3nczbsrqayp11l58k1jsjy47jk1-docker-layer/disk-image.qcow2', fmt=qcow2 size=1073741824 encryption=off cluster_size=65536 lazy_refcounts=off refcount_bits=16
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/yfl34z6w8s3c54b9994564alsfggqxwp-vm-run-stage2)
mke2fs 1.42.13 (17-May-2015)
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: ccb2d9d4-9711-44a5-af94-be074370afff
Superblock backups stored on blocks: 
    32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Writing superblocks and filesystem accounting information: done

bash: cannot set terminal process group (-1): Inappropriate ioctl for device
bash: no job control in this shell
bash-4.3# exit
/nix/store/h84kc62s87mknjrln5rd6s332zfxfrk5-stdenv/setup: line 867: /etc/pam.d/other: No such file or directory
[    6.408975] reboot: Power down
builder for ‘/nix/store/2s97hmi0x61mdl4mv1kh1kckxv4p5rqx-docker-layer.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/jx7bs22w4fnamm71nb7bcw27g9g3ampm-shadow-basic.tar.gz.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jx7bs22w4fnamm71nb7bcw27g9g3ampm-shadow-basic.tar.gz.drv’ failed

```
