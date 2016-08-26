From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-2.24 build failure: /bin/sh: bad interpreter: No such file or directory -- missing build-sandbox-paths glibc in the build chroot
Date: Fri, 26 Aug 2016 19:57:26 +0000
Message-ID: <18015.c242835713@nixpkgs.nixlore.dev>
In-Reply-To: <18015@nixpkgs.nixlore.dev>
References: <18015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18015#issuecomment-242835713
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, it seems the absence of proper glibc within the build chroot is the problem:

...so, from the following we can see that:
1.  the bash used is indeed /nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42/bin/bash
2.  the required glibc isn't available within the chroot -- another one is:

```
[deepfire@andromedae:~]$ nix-store --realise -vvvv /nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv 2>&1 | grep 'mount.*\(bash\|glibc\).* to '
|   |   |   bind mounting ‘/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42/bin/bash’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/bin/sh’
|   |   |   bind mounting ‘/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42’
|   |   |   bind mounting ‘/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/nix/store/wl89vbkp25zp9xq1pgnvxlbm1cgqyb0q-bootstrap-glibc’
|   |   |   bind mounting ‘/tmp/nix-build-glibc-2.24.drv-6’ to ‘/nix/store/1yzzfs5fpyjgakvxxndwindgwrdq7lzc-glibc-2.24.drv.chroot/tmp/nix-build-glibc-2.24.drv-0’

[deepfire@andromedae:~]$ ldd /nix/store/a2li4sl9pxh9aflqia2gp7w88ayvjwci-bash-4.3-p42/bin/bash
    linux-vdso.so.1 (0x00007ffde9dd8000)
    libdl.so.2 => /nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/lib/libdl.so.2 (0x00007f19781cf000)
    libc.so.6 => /nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/lib/libc.so.6 (0x00007f1977e31000)
    /nix/store/i0jphfihyndhv9lh1bgi1vlzygc1w8n1-glibc-2.24/lib/ld-linux-x86-64.so.2 (0x00007f19783d3000)
```
