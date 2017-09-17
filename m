From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/40]_gnome3:_3.24_=E2=86=92_3.26?=
Date: Sun, 17 Sep 2017 14:16:51 +0000
Message-ID: <29392.c330049832@nixpkgs.nixlore.dev>
In-Reply-To: <29392@nixpkgs.nixlore.dev>
References: <29392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29392#issuecomment-330049832
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed gnome-software, though one plug-in contains libgio-2.0.so.0 twice and cannot find one of them, not sure it is of any concern.

```
$ ldd result/lib/gs-plugins-11/libgs_plugin_ubuntuone.so
    linux-vdso.so.1 (0x00007ffcb9944000)
    libgobject-2.0.so.0 => /nix/store/achna55hhdnk82slqa9rzd9mzg0y8xcs-glib-2.54.0/lib/libgobject-2.0.so.0 (0x00007fb56bd1a000)
    libglib-2.0.so.0 => /nix/store/achna55hhdnk82slqa9rzd9mzg0y8xcs-glib-2.54.0/lib/libglib-2.0.so.0 (0x00007fb56ba05000)
    libjson-glib-1.0.so.0 => /nix/store/pdmqrdi8vsx5n4vr3s0hw3q33p9iz2yx-json-glib-1.4.2/lib/libjson-glib-1.0.so.0 (0x00007fb56b7dd000)
    libsoup-2.4.so.1 => /nix/store/zfy6knhldhflk9sjdvg6iplr06kh2b7j-libsoup-2.59.90.1/lib/libsoup-2.4.so.1 (0x00007fb56b4ed000)
    libc.so.6 => /nix/store/sgjc1147vi5hd57ck9xgck5xjkydg5lz-glibc-2.25/lib/libc.so.6 (0x00007fb56b14e000)
    libpcre.so.1 => /nix/store/nqx8hjlw731k1ycqv3za4hdi2fg0qbs7-pcre-8.40/lib/libpcre.so.1 (0x00007fb56aedb000)
    libpthread.so.0 => /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/libpthread.so.0 (0x00007fb56acbd000)
    libffi.so.6 => /nix/store/irwfliq3dmrc8hhaqxk658jrx64r0zkj-libffi-3.2.1/lib/../lib64/libffi.so.6 (0x00007fb56aab4000)
    libgio-2.0.so.0 => not found
    libgio-2.0.so.0 => /nix/store/achna55hhdnk82slqa9rzd9mzg0y8xcs-glib-2.54.0/lib/libgio-2.0.so.0 (0x00007fb56a719000)
    libgmodule-2.0.so.0 => /nix/store/achna55hhdnk82slqa9rzd9mzg0y8xcs-glib-2.54.0/lib/libgmodule-2.0.so.0 (0x00007fb56a515000)
    libresolv.so.2 => /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/libresolv.so.2 (0x00007fb56a2ff000)
    libmount.so.1 => /nix/store/pr69pbfvl86g25x2pg2xf5xwh60dv7fl-util-linux-2.30/lib/libmount.so.1 (0x00007fb56a0ab000)
    libblkid.so.1 => /nix/store/pr69pbfvl86g25x2pg2xf5xwh60dv7fl-util-linux-2.30/lib/libblkid.so.1 (0x00007fb569e60000)
    libuuid.so.1 => /nix/store/pr69pbfvl86g25x2pg2xf5xwh60dv7fl-util-linux-2.30/lib/libuuid.so.1 (0x00007fb569c5b000)
    librt.so.1 => /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/librt.so.1 (0x00007fb569a53000)
    libxml2.so.2 => /nix/store/7kzghzh693a94kcgc4kshcv8a81q0j4i-libxml2-2.9.4/lib/libxml2.so.2 (0x00007fb5696ee000)
    libz.so.1 => /nix/store/6gxad5pia43zdcy0bc1ba8bxh7fhfpsg-zlib-1.2.11/lib/libz.so.1 (0x00007fb5694d7000)
    libm.so.6 => /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/libm.so.6 (0x00007fb5691c4000)
    libsqlite3.so.0 => /nix/store/lxdm6klbizw7w4glv6xfcbyc1kwd8nn4-sqlite-3.20.0/lib/libsqlite3.so.0 (0x00007fb568ec3000)
    libdl.so.2 => /nix/store/bwax7l3946zn3l806727sd1fk8ssjgpv-glibc-2.25-49/lib/libdl.so.2 (0x00007fb568cbf000)
    /nix/store/sgjc1147vi5hd57ck9xgck5xjkydg5lz-glibc-2.25/lib64/ld-linux-x86-64.so.2 (0x00007fb56c172000)
```
