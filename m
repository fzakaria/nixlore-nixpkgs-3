From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C++ binary compiled with -m32 doesn't run outside build environment
Date: Tue, 01 Oct 2019 21:44:04 +0000
Message-ID: <70179.c537245060@nixpkgs.nixlore.dev>
In-Reply-To: <70179@nixpkgs.nixlore.dev>
References: <70179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70179#issuecomment-537245060
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `dontPatchELF = true;` to the `mwe.nix` "fixes" this issue; thus this is seems to be a problem with patchelf.

Manually running `patchelf --debug --shrink-rpath tst-cxx` with both the `${pkgs.patchelf}` and `${pkgsi686Linux.patchelf}` shows the same result; it shrinks the rpath and removes the required path for libstdc++.so.6:

~~~
# executed during nix-build buildPhase
$ ldd tst-cxx
        linux-gate.so.1 (0xf7fd4000)
        libstdc++.so.6 => /nix/store/yfcj76xvkmzxd5jri3l76n4a5gc93xwp-gcc-7.4.0-lib/lib/libstdc++.so.6 (0xf7e49000)
        libm.so.6 => /nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib/32/libm.so.6 (0xf7d46000)
        libgcc_s.so.1 => /nix/store/yfcj76xvkmzxd5jri3l76n4a5gc93xwp-gcc-7.4.0-lib/lib/libgcc_s.so.1 (0xf7d28000)
        libc.so.6 => /nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib/32/libc.so.6 (0xf7b54000)
        /nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib/32/ld-linux.so.2 (0xf7fd5000)

$ patchelf --debug --shrink-rpath tst-cxx
patching ELF file `tst-cxx'
Kernel page size is 4096 bytes
removing directory `/nix/store/x11ar1k58y1m5zkddwa48mpd788p0jzb-mwe2/lib64' from RPATH
removing directory `/nix/store/x11ar1k58y1m5zkddwa48mpd788p0jzb-mwe2/lib' from RPATH
removing directory `/nix/store/yfcj76xvkmzxd5jri3l76n4a5gc93xwp-gcc-7.4.0-lib/lib' from RPATH
removing directory `/nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib/32' from RPATH
new rpath is `/nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib:/nix/store/yfcj76xvkmzxd5jri3l76n4a5gc93xwp-gcc-7.4.0-lib/lib64'

$ ldd tst-cxx
        linux-gate.so.1 (0xf7fd4000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/sjsvwd9sqxjflmslnf8xs48aqpkb2sjy-glibc-2.27/lib/libm.so.6 (0xf7ecc000)
        libgcc_s.so.1 => /nix/store/sjsvwd9sqxjflmslnf8xs48aqpkb2sjy-glibc-2.27/lib/libgcc_s.so.1 (0xf7eaf000)
        libc.so.6 => /nix/store/sjsvwd9sqxjflmslnf8xs48aqpkb2sjy-glibc-2.27/lib/libc.so.6 (0xf7cdb000)
        /nix/store/v1dks37jzwmy7r7sfd1famp99508sln6-glibc-multi-2.27/lib/32/ld-linux.so.2 (0xf7fd5000)

~~~
