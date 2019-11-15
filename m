From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keepassxc: aborting with `libgcc_s.so.1 must be installed for pthread_cancel to work`
Date: Fri, 15 Nov 2019 14:45:41 +0000
Message-ID: <72818.c554386319@nixpkgs.nixlore.dev>
In-Reply-To: <72818@nixpkgs.nixlore.dev>
References: <72818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72818#issuecomment-554386319
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is:
```
$ ldd /nix/store/l1l85wlapggm9jiqyxxbj2gggmljn75m-keepassxc-2.5.0/bin/.keepassxc-wrapped  
        linux-vdso.so.1 (0x00007ffe4b314000)
        libQt5Svg.so.5 => /nix/store/q7z2h8w68wgm2zhp2j42hab57fzqx5m4-qtsvg-5.12.5/lib/libQt5Svg.so.5 (0x00007f2fb7d83000)
        libqrencode.so.4 => /nix/store/ln3wvaqwz0b46m23wdb8xdlcncyd2224-qrencode-4.0.2/lib/libqrencode.so.4 (0x00007f2fb7d74000)
        libQt5Concurrent.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5Concurrent.so.5 (0x00007f2fb7d6c000)
        libsodium.so.23 => /nix/store/52321v94apchp4l1r1d7w8sb9pvl81k0-libsodium-1.0.18/lib/libsodium.so.23 (0x00007f2fb7d0e000)
        libykpers-1.so.1 => /nix/store/h0nzlj12l50ldh7i5k7q7r2zr1cnmdjx-yubikey-personalization-1.20.0/lib/libykpers-1.so.1 (0x00007f2fb7cf9000)
        libargon2.so.1 => /nix/store/a3nwryn8hx0ibd4kzs1kvyyahv21zrc9-libargon2-20190702/lib/libargon2.so.1 (0x00007f2fb7cef000)
        libz.so.1 => /nix/store/m1qb538b5ic2j822zyjyj5h3i04lyca0-zlib-1.2.11/lib/libz.so.1 (0x00007f2fb7cd0000)
        libQt5Network.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5Network.so.5 (0x00007f2fb7b18000)
        libQt5Widgets.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5Widgets.so.5 (0x00007f2fb7490000)
        libQt5Gui.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5Gui.so.5 (0x00007f2fb6ef1000)
        libgcrypt.so.20 => /nix/store/bm9bn1ij7nvn6d699rajwzx93nsrkvld-libgcrypt-1.8.5/lib/libgcrypt.so.20 (0x00007f2fb6dd2000)
        libquazip5.so.1 => /nix/store/6fq1wm54lq5b8dlwflchli4dkw5ylc0s-quazip-0.8.1/lib/libquazip5.so.1 (0x00007f2fb6d9b000)
        libQt5DBus.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5DBus.so.5 (0x00007f2fb6d02000)
        libQt5Core.so.5 => /nix/store/pd85dk5n69lqrh14cbnn97bgc51xszcx-qtbase-5.12.5/lib/libQt5Core.so.5 (0x00007f2fb67b5000)
        libstdc++.so.6 => /nix/store/ddkfn28jz1xhn7czbxrliiq3ap4m5mln-gcc-8.3.0-lib/lib/libstdc++.so.6 (0x00007f2fb662a000)
        libm.so.6 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libm.so.6 (0x00007f2fb6492000)
        libc.so.6 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libc.so.6 (0x00007f2fb62dc000)
        libpthread.so.0 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libpthread.so.0 (0x00007f2fb62bb000)
        libGL.so.1 => /nix/store/qn56m27y5p8qy1klpka96m3cj2cx0zmc-libGL-1.2.0/lib/libGL.so.1 (0x00007f2fb6220000)
        libgcc_s.so.1 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libgcc_s.so.1 (0x00007f2fb600a000)
        /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f2fb8265000)
        libyubikey.so.0 => /nix/store/318r48bldzinxrzxcwn1m5r0iqiv9xi7-libyubikey-1.13/lib/libyubikey.so.0 (0x00007f2fb6003000)
        libusb-1.0.so.0 => /nix/store/abfj2x15206lhy5xii6xv22rchlifdzv-libusb-1.0.23/lib/libusb-1.0.so.0 (0x00007f2fb5fe6000)
        libjson-c.so.4 => /nix/store/psgdpgyxzrz5kzg7ni3xlv70linw32yx-json-c-0.13.1/lib/libjson-c.so.4 (0x00007f2fb5fd4000)
        libdl.so.2 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libdl.so.2 (0x00007f2fb5fcf000)
        libssl.so.1.1 => /nix/store/m0pcwqyr1pfkd3hndpiljrh681xb5an8-openssl-1.1.1d/lib/libssl.so.1.1 (0x00007f2fb5f37000)
        libcrypto.so.1.1 => /nix/store/m0pcwqyr1pfkd3hndpiljrh681xb5an8-openssl-1.1.1d/lib/libcrypto.so.1.1 (0x00007f2fb5c4e000)
        libpng16.so.16 => /nix/store/z261ssc7dnds01l0pbwbpvdpc4ckiqd3-libpng-apng-1.6.37/lib/libpng16.so.16 (0x00007f2fb5c15000)
        libharfbuzz.so.0 => /nix/store/xk5qx1grk2rbmhvq3knfvhd6myzaf1qr-harfbuzz-2.6.2/lib/libharfbuzz.so.0 (0x00007f2fb5b14000)
        libgpg-error.so.0 => /nix/store/fysk0m4xjhgxp7vlqajlhl71pyml9i45-libgpg-error-1.36/lib/libgpg-error.so.0 (0x00007f2fb5aee000)
        libdbus-1.so.3 => /nix/store/xn8nh5rcb4gl47rkandh8xgqr5zhl7ly-dbus-1.12.16-lib/lib/libdbus-1.so.3 (0x00007f2fb5a9a000)
        libicui18n.so.64 => /nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2/lib/libicui18n.so.64 (0x00007f2fb5794000)
        libicuuc.so.64 => /nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2/lib/libicuuc.so.64 (0x00007f2fb55b7000)
        libicudata.so.64 => /nix/store/713z2dlgbi0nspi5hyl6hbf0m2kr7li3-icu4c-64.2/lib/libicudata.so.64 (0x00007f2fb3b71000)
        libpcre2-16.so.0 => /nix/store/z28gsd8q0sgbcz5pz58fsx1jw9f5rbpy-pcre2-10.33/lib/libpcre2-16.so.0 (0x00007f2fb3aef000)
        libgthread-2.0.so.0 => /nix/store/xadgljbcczv827ikqanwkr4brg23bblh-glib-2.62.1/lib/libgthread-2.0.so.0 (0x00007f2fb3aea000)
        libglib-2.0.so.0 => /nix/store/xadgljbcczv827ikqanwkr4brg23bblh-glib-2.62.1/lib/libglib-2.0.so.0 (0x00007f2fb39c3000)
        libGLX.so.0 => /nix/store/ym4x1sv39xgsc4hvhdnmavbwy4yg2wsc-libglvnd-1.2.0/lib/libGLX.so.0 (0x00007f2fb398c000)
        libX11.so.6 => /nix/store/yj0fbvdqj445796qj4rk6ksjiv54v2l8-libX11-1.6.8/lib/libX11.so.6 (0x00007f2fb3849000)
        libXext.so.6 => /nix/store/caars8v8lksl333sv1y1v0z0wr3acvqg-libXext-1.3.4/lib/libXext.so.6 (0x00007f2fb3834000)
        libGLdispatch.so.0 => /nix/store/ym4x1sv39xgsc4hvhdnmavbwy4yg2wsc-libglvnd-1.2.0/lib/libGLdispatch.so.0 (0x00007f2fb3775000)
        libudev.so.1 => /nix/store/bxd5x9pkwdgp9p0mnh62ywg167c8rjhd-systemd-243-lib/lib/libudev.so.1 (0x00007f2fb3744000)
        libfreetype.so.6 => /nix/store/w9hvcicz50k6i744zrx85qjj789z1zxi-freetype-2.10.1/lib/libfreetype.so.6 (0x00007f2fb3682000)
        libbz2.so.1 => /nix/store/xvjxwc2hqddhk6g33m96dv66z7ch2mad-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007f2fb366f000)
        libgraphite2.so.3 => /nix/store/2ffr843rgr1624vjq8b2ipccls0i16ag-graphite2-1.3.6/lib/libgraphite2.so.3 (0x00007f2fb363e000)
        libsystemd.so.0 => /nix/store/bxd5x9pkwdgp9p0mnh62ywg167c8rjhd-systemd-243-lib/lib/libsystemd.so.0 (0x00007f2fb3584000)
        libpcre.so.1 => /nix/store/lvdkg0lsj2ds0645cps05ms0qfwggw8a-pcre-8.43/lib/libpcre.so.1 (0x00007f2fb350f000)
        libxcb.so.1 => /nix/store/3bx2ln5v3q968mcask06hzdsbiyz6nrg-libxcb-1.13.1/lib/libxcb.so.1 (0x00007f2fb34e4000)
        librt.so.1 => /nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/librt.so.1 (0x00007f2fb34da000)
        liblzma.so.5 => /nix/store/j02gkp91nnjlbp6j58lgaj5gx41f4cci-xz-5.2.4/lib/liblzma.so.5 (0x00007f2fb34b0000)
        liblz4.so.1 => /nix/store/v211m3q7q3bfvkl6kjbgv3dmpk1c83ij-lz4-1.9.1/lib/liblz4.so.1 (0x00007f2fb347a000)
        libcap.so.2 => /nix/store/17xr28nkr5ag10w386pxykvxy9kfq8wl-libcap-2.27-lib/lib/libcap.so.2 (0x00007f2fb3473000)
        libXau.so.6 => /nix/store/mvfsza13qlz67n5d887nxgllnay1skvl-libXau-1.0.9/lib/libXau.so.6 (0x00007f2fb346e000)
        libXdmcp.so.6 => /nix/store/6sbvcf18d0if893lrmyyw251vs62hhsi-libXdmcp-1.1.3/lib/libXdmcp.so.6 (0x00007f2fb3466000)
```

Indeed, `libgcc_s.so.1` is correctly linked to `/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27/lib/libgcc_s.so.1`.
