From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: Fix 2.0.3
Date: Wed, 13 Apr 2016 10:04:07 +0000
Message-ID: <14630.c209349815@nixpkgs.nixlore.dev>
In-Reply-To: <14630@nixpkgs.nixlore.dev>
References: <14630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14630#issuecomment-209349815
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

slack 2.0.3 is missing half of it's libraries for me for some reason.

```
$ ldd /nix/store/d9ilhkmhhrgja348iar0gp57a4rk71nn-slack-2.0.3/lib/slack/slack
    linux-vdso.so.1 (0x00007fff855c8000)
    libnode.so => /nix/store/d9ilhkmhhrgja348iar0gp57a4rk71nn-slack-2.0.3/lib/slack/libnode.so (0x00007f172c302000)
    libpthread.so.0 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libpthread.so.0 (0x00007f172c0e5000)
    libgtk-x11-2.0.so.0 => not found
    libgdk-x11-2.0.so.0 => not found
    libatk-1.0.so.0 => not found
    libpangocairo-1.0.so.0 => not found
    libcairo.so.2 => not found
    libpango-1.0.so.0 => not found
    libfreetype.so.6 => not found
    libfontconfig.so.1 => not found
    libnotify.so.4 => /nix/store/qpp6yjw6wllkinaw8j6frfs8pn9r2y9w-libnotify-0.7.6/lib/libnotify.so.4 (0x00007f172bede000)
    libgdk_pixbuf-2.0.so.0 => not found
    libgio-2.0.so.0 => not found
    libgobject-2.0.so.0 => not found
    libdbus-1.so.3 => not found
    libXi.so.6 => not found
    libXcursor.so.1 => not found
    libXdamage.so.1 => not found
    libXrandr.so.2 => not found
    libXcomposite.so.1 => not found
    libXext.so.6 => not found
    libXfixes.so.3 => not found
    libXrender.so.1 => not found
    libX11.so.6 => not found
    libXtst.so.6 => /nix/store/d4ql0xk08kli2mj272i6hdkwa5s3h7kd-libXtst-1.2.2/lib/libXtst.so.6 (0x00007f172bcd8000)
    libgconf-2.so.4 => /nix/store/1cq3n2smbqikavlwy7safq24537adsfr-gconf-2.32.4/lib/libgconf-2.so.4 (0x00007f172ba98000)
    libgmodule-2.0.so.0 => not found
    librt.so.1 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/librt.so.1 (0x00007f172b890000)
    libglib-2.0.so.0 => not found
    libnss3.so => not found
    libnssutil3.so => not found
    libsmime3.so => not found
    libnspr4.so => not found
    libffmpeg.so => /nix/store/d9ilhkmhhrgja348iar0gp57a4rk71nn-slack-2.0.3/lib/slack/libffmpeg.so (0x00007f172b4c8000)
    libasound.so.2 => not found
    libcups.so.2 => not found
    libdl.so.2 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libdl.so.2 (0x00007f172b2c4000)
    libexpat.so.1 => not found
    libstdc++.so.6 => not found
    libm.so.6 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libm.so.6 (0x00007f172afbf000)
    libgcc_s.so.1 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libgcc_s.so.1 (0x00007f172ada9000)
    libc.so.6 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libc.so.6 (0x00007f172aa07000)
    /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/ld-linux-x86-64.so.2 (0x00007f172d77f000)
    libstdc++.so.6 => not found
    libgdk_pixbuf-2.0.so.0 => /nix/store/0mz4p7pm5acvldp79ch6m1bkqbniz6r0-gdk-pixbuf-2.32.3/lib/libgdk_pixbuf-2.0.so.0 (0x00007f172a7e5000)
    libpng16.so.16 => /nix/store/ajva20yvb3wdkwq2ghv3hmfy20ql4xjm-libpng-apng-1.6.20/lib/libpng16.so.16 (0x00007f172a5b1000)
    libgio-2.0.so.0 => /nix/store/4yqw3m09xrhv8ykfdxzjds41d3c7klfj-glib-2.46.2/lib/libgio-2.0.so.0 (0x00007f172a235000)
    libgmodule-2.0.so.0 => /nix/store/4yqw3m09xrhv8ykfdxzjds41d3c7klfj-glib-2.46.2/lib/libgmodule-2.0.so.0 (0x00007f172a032000)
    libz.so.1 => /nix/store/xcvj60a669vm2mzsh29d7kim1fhsidal-zlib-1.2.8/lib/libz.so.1 (0x00007f1729e19000)
    libresolv.so.2 => /nix/store/zsk34dk2wdzkryllmhfyh1bqkp77lsn6-glibc-2.23/lib/libresolv.so.2 (0x00007f1729c02000)
    libgobject-2.0.so.0 => /nix/store/4yqw3m09xrhv8ykfdxzjds41d3c7klfj-glib-2.46.2/lib/libgobject-2.0.so.0 (0x00007f17299b1000)
    libffi.so.6 => /nix/store/8landgd7326l2sg4vigh7hrdwjsi3qa3-libffi-3.2.1/lib/../lib64/libffi.so.6 (0x00007f17297a7000)
    libglib-2.0.so.0 => /nix/store/4yqw3m09xrhv8ykfdxzjds41d3c7klfj-glib-2.46.2/lib/libglib-2.0.so.0 (0x00007f172949b000)
    libpcre.so.1 => /nix/store/r38a3bm6s4hqylchwhj22p88diphvyd3-pcre-8.38/lib/libpcre.so.1 (0x00007f172922d000)
    libXi.so.6 => /nix/store/rmb1alk6gci5kk0c213zj0i4ai58344c-libXi-1.7.6/lib/libXi.so.6 (0x00007f172901e000)
    libXext.so.6 => /nix/store/95y8cxz32vy4077dzd5jggg8l3x6zs8c-libXext-1.3.3/lib/libXext.so.6 (0x00007f1728e0c000)
    libX11.so.6 => /nix/store/if95xly2nygkvgsmb3xbn17d2p1kzh34-libX11-1.6.3/lib/libX11.so.6 (0x00007f1728ad1000)
    libxcb.so.1 => /nix/store/pb3rxnmp77wb7h7wijp5fyar4zrpl8ip-libxcb-1.11.1/lib/libxcb.so.1 (0x00007f17288b2000)
    libXau.so.6 => /nix/store/fls104kb2s3d3828q6k2civ4ab1gfc7n-libXau-1.0.8/lib/libXau.so.6 (0x00007f17286af000)
    libXdmcp.so.6 => /nix/store/g8ymh2v9q1lc2zdzsj0986g5jzbv6i4a-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007f17284aa000)
    libORBit-2.so.0 => /nix/store/4w1gsggpny6vxfh1k0xwssc2h871fps6-ORBit2-2.14.19/lib/libORBit-2.so.0 (0x00007f172823b000)
    libgthread-2.0.so.0 => /nix/store/4yqw3m09xrhv8ykfdxzjds41d3c7klfj-glib-2.46.2/lib/libgthread-2.0.so.0 (0x00007f172803a000)

$ ldd /nix/store/95n9h4rsxrxv4pwsk4lmphadrcbvniph-slack-2.0.1/bin/slack
    linux-vdso.so.1 (0x00007fff84592000)
    libnode.so => /nix/store/95n9h4rsxrxv4pwsk4lmphadrcbvniph-slack-2.0.1/share/slack/libnode.so (0x00007f8bd42de000)
    libpthread.so.0 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libpthread.so.0 (0x00007f8bd40c1000)
    libgtk-x11-2.0.so.0 => /nix/store/3y3smbh3x7mp127fcg8w7kyssn6zpfh3-gtk+-2.24.29/lib/libgtk-x11-2.0.so.0 (0x00007f8bd3a85000)
    libgdk-x11-2.0.so.0 => /nix/store/3y3smbh3x7mp127fcg8w7kyssn6zpfh3-gtk+-2.24.29/lib/libgdk-x11-2.0.so.0 (0x00007f8bd37d0000)
    libatk-1.0.so.0 => /nix/store/xi44mvahp13lz6bhl0a6938drqfiziyc-atk-2.18.0/lib/libatk-1.0.so.0 (0x00007f8bd35aa000)
    libpangocairo-1.0.so.0 => /nix/store/9rnzfrypl9qyzq8n40m3a41krkjn73qa-pango-1.38.1/lib/libpangocairo-1.0.so.0 (0x00007f8bd339d000)
    libcairo.so.2 => /nix/store/sh89i4q9bwnz3yw796xylbp17s7c2q6h-cairo-1.14.4/lib/libcairo.so.2 (0x00007f8bd3078000)
    libpango-1.0.so.0 => /nix/store/9rnzfrypl9qyzq8n40m3a41krkjn73qa-pango-1.38.1/lib/libpango-1.0.so.0 (0x00007f8bd2e2e000)
    libfreetype.so.6 => /nix/store/7s73zagckmpsi66lmxwvyzqgd98d3ala-freetype-2.6.2/lib/libfreetype.so.6 (0x00007f8bd2b26000)
    libfontconfig.so.1 => /nix/store/n8qab78x44cfg2a1cgsgq5icslhwdgf9-fontconfig-2.11.1/lib/libfontconfig.so.1 (0x00007f8bd28e9000)
    libnotify.so.4 => /nix/store/n1jnw77kjf546r891mk6w4l3rpdpj2yr-libnotify-0.7.6/lib/libnotify.so.4 (0x00007f8bd26e2000)
    libgdk_pixbuf-2.0.so.0 => /nix/store/wj730bzifi4d64mgyd9ngk1vc358f5s7-gdk-pixbuf-2.32.3/lib/libgdk_pixbuf-2.0.so.0 (0x00007f8bd24c0000)
    libgio-2.0.so.0 => /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libgio-2.0.so.0 (0x00007f8bd2142000)
    libgobject-2.0.so.0 => /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libgobject-2.0.so.0 (0x00007f8bd1ef1000)
    libdbus-1.so.3 => /nix/store/s3vc7x19ij1d3551i05fs0f3rlg65rpg-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007f8bd1caa000)
    libXi.so.6 => /nix/store/ibzb8h111fjn7wc2ig186sgzpyklmjr7-libXi-1.7.6/lib/libXi.so.6 (0x00007f8bd1a9b000)
    libXcursor.so.1 => /nix/store/cw8b0az1jlxki6fmaclssjzvb9y3csml-libXcursor-1.1.14/lib/libXcursor.so.1 (0x00007f8bd1891000)
    libXdamage.so.1 => /nix/store/5gvaq1g21zzwh17ys66and3x3mq3mqrz-libXdamage-1.1.4/lib/libXdamage.so.1 (0x00007f8bd168f000)
    libXrandr.so.2 => /nix/store/ay1sds0v2drv9rzky4s2vk88c5k311l3-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007f8bd1485000)
    libXcomposite.so.1 => /nix/store/1isjskbmxb5kr50ckf4c8s61f7212qcz-libXcomposite-0.4.4/lib/libXcomposite.so.1 (0x00007f8bd1282000)
    libXext.so.6 => /nix/store/gi35mgkyjlxl5djcy5jwk4lmscv1mhfi-libXext-1.3.3/lib/libXext.so.6 (0x00007f8bd1070000)
    libXfixes.so.3 => /nix/store/n3ni0w59jiifmnyq94bv614d1rs1sg9h-libXfixes-5.0.1/lib/libXfixes.so.3 (0x00007f8bd0e6b000)
    libXrender.so.1 => /nix/store/qf8rsg35zhrlmgmwr33kxiy9ba0jh3ww-libXrender-0.9.9/lib/libXrender.so.1 (0x00007f8bd0c61000)
    libX11.so.6 => /nix/store/0nyp0fxp6pa8r6y2zg5rwxlcjddafcp6-libX11-1.6.3/lib/libX11.so.6 (0x00007f8bd0924000)
    libXtst.so.6 => /nix/store/20ma0pxb6njq4ng8ypzs8yjjcpsr6c1z-libXtst-1.2.2/lib/libXtst.so.6 (0x00007f8bd071e000)
    libgconf-2.so.4 => /nix/store/yvizjq0hp9pja0sccrghz1krq27fv47c-gconf-2.32.4/lib/libgconf-2.so.4 (0x00007f8bd04de000)
    libgmodule-2.0.so.0 => /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libgmodule-2.0.so.0 (0x00007f8bd02db000)
    librt.so.1 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/librt.so.1 (0x00007f8bd00d3000)
    libglib-2.0.so.0 => /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libglib-2.0.so.0 (0x00007f8bcfd9d000)
    libnss3.so => /nix/store/lf55scc29chiarwcdvh2qdayfsr9g2i0-nss-3.23/lib/libnss3.so (0x00007f8bcfa79000)
    libnssutil3.so => /nix/store/lf55scc29chiarwcdvh2qdayfsr9g2i0-nss-3.23/lib/libnssutil3.so (0x00007f8bcf84c000)
    libsmime3.so => /nix/store/lf55scc29chiarwcdvh2qdayfsr9g2i0-nss-3.23/lib/libsmime3.so (0x00007f8bcf625000)
    libnspr4.so => /nix/store/y3qr189fdkqrv668pljhr9plwg1pyxds-nspr-4.12/lib/libnspr4.so (0x00007f8bcf3e7000)
    libffmpeg.so => /nix/store/95n9h4rsxrxv4pwsk4lmphadrcbvniph-slack-2.0.1/share/slack/libffmpeg.so (0x00007f8bcf01f000)
    libasound.so.2 => /nix/store/js1bb6d27xgv64xz7khwhb2m1ij4wg6w-alsa-lib-1.1.0/lib/libasound.so.2 (0x00007f8bced1c000)
    libcups.so.2 => /nix/store/rdp4z92qb7jr082pfl5b7jxwiiv3pic0-cups-2.1.3/lib/libcups.so.2 (0x00007f8bceaaa000)
    libdl.so.2 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libdl.so.2 (0x00007f8bce8a6000)
    libexpat.so.1 => /nix/store/bi5p7jq0xvha3aqlzkyh2yziwl19nh78-expat-2.1.0/lib/libexpat.so.1 (0x00007f8bce67d000)
    libstdc++.so.6 => /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib64/libstdc++.so.6 (0x00007f8bce372000)
    libm.so.6 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libm.so.6 (0x00007f8bce06e000)
    libgcc_s.so.1 => /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib64/libgcc_s.so.1 (0x00007f8bcde58000)
    libc.so.6 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libc.so.6 (0x00007f8bcdabc000)
    /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/ld-linux-x86-64.so.2 (0x00007f8bd575b000)
    libXinerama.so.1 => /nix/store/1lq0q3q8f218h7dayj2lq8wrfhqsb746-libXinerama-1.1.3/lib/libXinerama.so.1 (0x00007f8bcd8ba000)
    libpixman-1.so.0 => /nix/store/as3wa26agm3dm7assri652ddrfzlhqvz-pixman-0.34.0/lib/libpixman-1.so.0 (0x00007f8bcd613000)
    libEGL.so.1 => /run/opengl-driver/lib/libEGL.so.1 (0x00007f8bcd3e6000)
    libgbm.so.1 => /run/opengl-driver/lib/libgbm.so.1 (0x00007f8bcd1d9000)
    libwayland-client.so.0 => /nix/store/jbsmwhcxihzc70lckpzv9w9s3868hy7r-wayland-1.9.0/lib/libwayland-client.so.0 (0x00007f8bccfcb000)
    libwayland-server.so.0 => /nix/store/jbsmwhcxihzc70lckpzv9w9s3868hy7r-wayland-1.9.0/lib/libwayland-server.so.0 (0x00007f8bccdba000)
    libxcb-shm.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-shm.so.0 (0x00007f8bccbb8000)
    libGL.so.1 => /run/opengl-driver/lib/libGL.so.1 (0x00007f8bcc92d000)
    libxcb-dri3.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-dri3.so.0 (0x00007f8bcc72b000)
    libxcb-present.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-present.so.0 (0x00007f8bcc529000)
    libxcb-randr.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-randr.so.0 (0x00007f8bcc31d000)
    libxcb-xfixes.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-xfixes.so.0 (0x00007f8bcc117000)
    libxcb-render.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-render.so.0 (0x00007f8bcbf0e000)
    libxcb-shape.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-shape.so.0 (0x00007f8bcbd0b000)
    libxcb-sync.so.1 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-sync.so.1 (0x00007f8bcbb06000)
    libxshmfence.so.1 => /nix/store/4gwkz03lx6d7a3zn8br9fg8xmvn2za8m-libxshmfence-1.2/lib/libxshmfence.so.1 (0x00007f8bcb904000)
    libglapi.so.0 => /run/opengl-driver/lib/libglapi.so.0 (0x00007f8bcb6d6000)
    libX11-xcb.so.1 => /nix/store/0nyp0fxp6pa8r6y2zg5rwxlcjddafcp6-libX11-1.6.3/lib/libX11-xcb.so.1 (0x00007f8bcb4d5000)
    libxcb-glx.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-glx.so.0 (0x00007f8bcb2bf000)
    libxcb-dri2.so.0 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb-dri2.so.0 (0x00007f8bcb0bb000)
    libXxf86vm.so.1 => /nix/store/kzla908nhqc2wzcgklnvix4fvw5zbk5k-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007f8bcaeb6000)
    libxcb.so.1 => /nix/store/0qrbbn32ifxp49vbxbc28k8sp1121qc7-libxcb-1.11.1/lib/libxcb.so.1 (0x00007f8bcac97000)
    libXau.so.6 => /nix/store/23l7kr3900f6mzy3jg58ji514j0yr91c-libXau-1.0.8/lib/libXau.so.6 (0x00007f8bcaa94000)
    libXdmcp.so.6 => /nix/store/2alf23hgwqg3zp5sqclwz8zvbn0dpcl7-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007f8bca88f000)
    libdrm.so.2 => /nix/store/bcihcd6qp02c7xzmcpwjyy17clrphld3-libdrm-2.4.66/lib/libdrm.so.2 (0x00007f8bca681000)
    libresolv.so.2 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libresolv.so.2 (0x00007f8bca46a000)
    libpangoft2-1.0.so.0 => /nix/store/9rnzfrypl9qyzq8n40m3a41krkjn73qa-pango-1.38.1/lib/libpangoft2-1.0.so.0 (0x00007f8bca254000)
    libharfbuzz.so.0 => /nix/store/y2dhlfpy5k8xyaz3fb7wav0l6c8yipd8-harfbuzz-1.1.2/lib/libharfbuzz.so.0 (0x00007f8bc9ff1000)
    libgraphite2.so.3 => /nix/store/cky8mw5p4gynkqf8hm1kb2vfrzxjl3m4-graphite2-1.3.6/lib/libgraphite2.so.3 (0x00007f8bc9dbf000)
    libgthread-2.0.so.0 => /nix/store/h4pnadn5a1fzb5zdcpr6jxkrd7y91nmx-glib-2.46.2/lib/libgthread-2.0.so.0 (0x00007f8bc9bbe000)
    libffi.so.6 => /nix/store/nnjvmplfmzpc22ls4p9h4c7c61rppzc5-libffi-3.2.1/lib/../lib64/libffi.so.6 (0x00007f8bc99b4000)
    libbz2.so.1.0 => /nix/store/ymjf7jwbg1xidafhksi9csqzfsb02zqx-bzip2-1.0.6/lib/libbz2.so.1.0 (0x00007f8bc97a4000)
    libpng16.so.16 => /nix/store/mwmd1l4948kwwznhh89d28akjipxr91d-libpng-apng-1.6.20/lib/libpng16.so.16 (0x00007f8bc9570000)
    libz.so.1 => /nix/store/wwh7mhwh269sfjkm6k5665b5kgp7jrk2-zlib-1.2.8/lib/libz.so.1 (0x00007f8bc9358000)
    libORBit-2.so.0 => /nix/store/c8fjc7y32hfa16yj6blpi59gvif2nb1b-ORBit2-2.14.19/lib/libORBit-2.so.0 (0x00007f8bc90e8000)
    libplc4.so => /nix/store/y3qr189fdkqrv668pljhr9plwg1pyxds-nspr-4.12/lib/libplc4.so (0x00007f8bc8ee4000)
    libplds4.so => /nix/store/y3qr189fdkqrv668pljhr9plwg1pyxds-nspr-4.12/lib/libplds4.so (0x00007f8bc8ce1000)
    libgnutls.so.30 => /nix/store/4k4d887rx3rg9ab7qpr4szpc345jgibg-gnutls-3.4.6/lib/libgnutls.so.30 (0x00007f8bc89b2000)
    libavahi-common.so.3 => /nix/store/nh92id5z20cwv0x9zwazfhn3bs2s3mpf-avahi-0.6.31/lib/libavahi-common.so.3 (0x00007f8bc87a6000)
    libavahi-client.so.3 => /nix/store/nh92id5z20cwv0x9zwazfhn3bs2s3mpf-avahi-0.6.31/lib/libavahi-client.so.3 (0x00007f8bc8595000)
    libcrypt.so.1 => /nix/store/pv9sza1cf2kpawck7wbwdnhlip5h57lg-glibc-2.23/lib/libcrypt.so.1 (0x00007f8bc835a000)
    libp11-kit.so.0 => /nix/store/ga4lcs5zs928vyd2r7wnbqfb81aydc15-p11-kit-0.23.1/lib/libp11-kit.so.0 (0x00007f8bc80f8000)
    libidn.so.11 => /nix/store/c8612a6v86fhm9akb63nxnmx9f13nwqa-libidn-1.32/lib/libidn.so.11 (0x00007f8bc7ec5000)
    libtasn1.so.6 => /nix/store/ihai127j27kh66xv5m36n3fz76fsvdfl-libtasn1-4.7/lib/libtasn1.so.6 (0x00007f8bc7cb3000)
    libnettle.so.6 => /nix/store/lax9yigjbx4dwyfnv6sm3k303hpbh9q6-nettle-3.1.1/lib/libnettle.so.6 (0x00007f8bc7a7c000)
    libhogweed.so.4 => /nix/store/lax9yigjbx4dwyfnv6sm3k303hpbh9q6-nettle-3.1.1/lib/libhogweed.so.4 (0x00007f8bc7849000)
    libgmp.so.10 => /nix/store/6f3nbgg28xxyq2mdzdxl0j06dry90sgl-gmp-5.1.3/lib/libgmp.so.10 (0x00007f8bc75c4000)
    libssp.so.0 => /nix/store/ikzdbd65z7453spdvm05r0izd56zdvkx-gcc-4.9.3/lib/libssp.so.0 (0x00007f8bc73c2000)
```
