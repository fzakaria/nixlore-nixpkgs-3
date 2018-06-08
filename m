From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Current phantomjs2 not being linked with libQt5Core.so.5?
Date: Fri, 08 Jun 2018 11:24:15 +0000
Message-ID: <41680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41680
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


cc @aflatter 

Under linux (debian), using the NixOS 18.03 branch, the currently shipped `phantomjs2` binary doesn't appear to be being rpath-linked with `libQt5Core.so.5`? This causes execution to fail.

### Steps to reproduce

```
$ nix-shell --pure -p phantomjs2 -p glibc -p which
[nix-shell]$ ldd $(dirname $(which phantomjs))/.phantomjs-wrapped
        linux-vdso.so.1 (0x00007fff2bdf8000)
        libdl.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libdl.so.2 (0x00007fbea4183000)
        libQt5WebKitWidgets.so.5 => /nix/store/daiqjdh21x8m6xpyzi34gs78cwffbfwj-qtwebkit-5.9.1/lib/libQt5WebKitWidgets.so.5 (0x00007fbea3f3d000)
        libQt5PrintSupport.so.5 => /nix/store/9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5PrintSupport.so.5 (0x00007fbea3cce000)
        libQt5Widgets.so.5 => /nix/store/9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5Widgets.so.5 (0x00007fbea3477000)
        libQt5WebKit.so.5 => /nix/store/daiqjdh21x8m6xpyzi34gs78cwffbfwj-qtwebkit-5.9.1/lib/libQt5WebKit.so.5 (0x00007fbea0d7a000)
        libQt5Gui.so.5 => /nix/store/9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5Gui.so.5 (0x00007fbea0699000)
        libQt5Network.so.5 => /nix/store/9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5Network.so.5 (0x00007fbea030c000)
        libQt5Core.so.5 => not found
        libGL.so.1 => /nix/store/2c1fhszral7gvmwiiw77lqs9p198qch9-mesa-noglu-17.3.6/lib/libGL.so.1 (0x00007fbea0099000)
        libpthread.so.0 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libpthread.so.0 (0x00007fbe9fe7b000)
        libstdc++.so.6 => /nix/store/4zd34747fz0ggzzasy4icgn3lmy89pra-gcc-7.3.0-lib/lib/libstdc++.so.6 (0x00007fbe9fafb000)
        libm.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libm.so.6 (0x00007fbe9f7af000)
        libgcc_s.so.1 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libgcc_s.so.1 (0x00007fbe9f599000)
        libc.so.6 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libc.so.6 (0x00007fbe9f1e7000)
        /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/ld-linux-x86-64.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib64/ld-linux-x86-64.so.2 (0x00007fbea4387000)
        libQt5Core.so.5 => not found
        libXext.so.6 => /nix/store/6kxjhq0fyzjwfswj2dlngkmp6yqv0bcd-libXext-1.3.3/lib/libXext.so.6 (0x00007fbe9efd5000)
        libX11.so.6 => /nix/store/c1giyb1n28nvfpap73c4by4syiw52jv2-libX11-1.6.5/lib/libX11.so.6 (0x00007fbe9ec96000)
        libxslt.so.1 => /nix/store/869lglky436jrbfhkn2zi1vz5dhn22n6-libxslt-1.1.32/lib/libxslt.so.1 (0x00007fbe9ea5b000)
        libz.so.1 => /nix/store/r43dk927l97n78rff7hnvsq49f3szkg6-zlib-1.2.11/lib/libz.so.1 (0x00007fbe9e844000)
        libxml2.so.2 => /nix/store/8w1hhh47h9qffs1vr8x22m9gbnpcyisd-libxml2-2.9.7/lib/libxml2.so.2 (0x00007fbe9e4e0000)
        libgio-2.0.so.0 => /nix/store/x5qz2xrfqd89kwk1jy7ar8z6b8yasbdf-glib-2.54.3/lib/libgio-2.0.so.0 (0x00007fbe9e144000)
        libgstapp-1.0.so.0 => /nix/store/vspg40x7qqmrcxf99927j2x4kalli98z-gst-plugins-base-1.12.3/lib/libgstapp-1.0.so.0 (0x00007fbe9df35000)
        libgstpbutils-1.0.so.0 => /nix/store/vspg40x7qqmrcxf99927j2x4kalli98z-gst-plugins-base-1.12.3/lib/libgstpbutils-1.0.so.0 (0x00007fbe9dcfd000)
        libgstvideo-1.0.so.0 => /nix/store/vspg40x7qqmrcxf99927j2x4kalli98z-gst-plugins-base-1.12.3/lib/libgstvideo-1.0.so.0 (0x00007fbe9da66000)
        libgstaudio-1.0.so.0 => /nix/store/vspg40x7qqmrcxf99927j2x4kalli98z-gst-plugins-base-1.12.3/lib/libgstaudio-1.0.so.0 (0x00007fbe9d7fa000)
        libgstbase-1.0.so.0 => /nix/store/h67ry6j8d5k5irgmgp2dx7dmnsy3g1ii-gstreamer-1.12.3/lib/libgstbase-1.0.so.0 (0x00007fbe9d595000)
        libgstreamer-1.0.so.0 => /nix/store/h67ry6j8d5k5irgmgp2dx7dmnsy3g1ii-gstreamer-1.12.3/lib/libgstreamer-1.0.so.0 (0x00007fbe9d25e000)
        libgobject-2.0.so.0 => /nix/store/x5qz2xrfqd89kwk1jy7ar8z6b8yasbdf-glib-2.54.3/lib/libgobject-2.0.so.0 (0x00007fbe9d00a000)
        libglib-2.0.so.0 => /nix/store/x5qz2xrfqd89kwk1jy7ar8z6b8yasbdf-glib-2.54.3/lib/libglib-2.0.so.0 (0x00007fbe9ccf6000)
        libsqlite3.so.0 => /nix/store/vra212sziwf4kh7gmnm3i36mh5q18lpj-sqlite-3.22.0/lib/libsqlite3.so.0 (0x00007fbe9c9f5000)
        libicui18n.so.59 => /nix/store/582nyi1kj60mpyhzxn4zw9xrkhvkgawv-icu4c-59.1/lib/libicui18n.so.59 (0x00007fbe9c57b000)
        libicuuc.so.59 => /nix/store/582nyi1kj60mpyhzxn4zw9xrkhvkgawv-icu4c-59.1/lib/libicuuc.so.59 (0x00007fbe9c1cb000)
        libicudata.so.59 => /nix/store/582nyi1kj60mpyhzxn4zw9xrkhvkgawv-icu4c-59.1/lib/libicudata.so.59 (0x00007fbe9a6b8000)
        libQt5Sensors.so.5 => /nix/store/ph3xppndrscp2vkrvw9ryrh8kxpi9iz4-qtsensors-5.10.1/lib/libQt5Sensors.so.5 (0x00007fbe9a476000)
        libQt5Positioning.so.5 => /nix/store/2rh1iay48i7a9pwab9ran03yfmwjgpc7-qtlocation-5.10.1/lib/libQt5Positioning.so.5 (0x00007fbe9a200000)
        libQt5OpenGL.so.5 => /nix/store/daiqjdh21x8m6xpyzi34gs78cwffbfwj-qtwebkit-5.9.1/lib/../../9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5OpenGL.so.5 (0x00007fbe99fa8000)
        libQt5Sql.so.5 => /nix/store/daiqjdh21x8m6xpyzi34gs78cwffbfwj-qtwebkit-5.9.1/lib/../../9lij6kfy2sw8yi3z042ql74p80cyigk3-qtbase-5.10.1/lib/libQt5Sql.so.5 (0x00007fbe99d5e000)
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        librt.so.1 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/librt.so.1 (0x00007fbe99b56000)
        libXrender.so.1 => /nix/store/283mkv0mvjqpm1mldm36783mfc7vv5lf-libXrender-0.9.10/lib/libXrender.so.1 (0x00007fbe9994b000)
        libXcomposite.so.1 => /nix/store/kr4qzwqlnw83czpk4y564vn02zchz18b-libXcomposite-0.4.4/lib/libXcomposite.so.1 (0x00007fbe99748000)
        libjpeg.so.62 => /nix/store/kacj9d5qs5xz4sfwa55yn6fillrqr5sx-libjpeg-turbo-1.5.3/lib/libjpeg.so.62 (0x00007fbe994e0000)
        libpng16.so.16 => /nix/store/cqfnjh20zx1jpqwbmpq51vaaiifkmwp8-libpng-apng-1.6.34/lib/libpng16.so.16 (0x00007fbe992aa000)
        libwebp.so.7 => /nix/store/miyqljpqv5qaz9ljknih6b3vr9isvbkw-libwebp-0.6.1/lib/libwebp.so.7 (0x00007fbe99041000)
        libQt5Quick.so.5 => /nix/store/a75v2zw4g6dr9diz5d1xqy7c0bj4pkgy-qtdeclarative-5.10.1/lib/libQt5Quick.so.5 (0x00007fbe989c9000)
        libQt5Qml.so.5 => /nix/store/a75v2zw4g6dr9diz5d1xqy7c0bj4pkgy-qtdeclarative-5.10.1/lib/libQt5Qml.so.5 (0x00007fbe98391000)
        libQt5Core.so.5 => not found
        libharfbuzz.so.0 => /nix/store/pivdhrk7kmbkdngcvn6mkiw019lpynx0-harfbuzz-1.7.1/lib/libharfbuzz.so.0 (0x00007fbe980f2000)
        libQt5Core.so.5 => not found
        libssl.so.1.0.0 => /nix/store/3ag1mbdvkg6jx29dl5wnwypvckkfy3sv-openssl-1.0.2o/lib/libssl.so.1.0.0 (0x00007fbe97e84000)
        libcrypto.so.1.0.0 => /nix/store/3ag1mbdvkg6jx29dl5wnwypvckkfy3sv-openssl-1.0.2o/lib/libcrypto.so.1.0.0 (0x00007fbe97a47000)
        libexpat.so.1 => /nix/store/h48w6zjixk49mj6p1q25vhyknyml10sk-expat-2.2.5/lib/libexpat.so.1 (0x00007fbe97815000)
        libxcb-dri3.so.0 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-dri3.so.0 (0x00007fbe97612000)
        libxcb-xfixes.so.0 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-xfixes.so.0 (0x00007fbe9740a000)
        libxcb-present.so.0 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-present.so.0 (0x00007fbe97207000)
        libxcb-sync.so.1 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-sync.so.1 (0x00007fbe97000000)
        libxshmfence.so.1 => /nix/store/9x87z5y2cgnmf8bymr61i8wkdasm245x-libxshmfence-1.2/lib/libxshmfence.so.1 (0x00007fbe96dfd000)
        libglapi.so.0 => /nix/store/2c1fhszral7gvmwiiw77lqs9p198qch9-mesa-noglu-17.3.6/lib/libglapi.so.0 (0x00007fbe96bcc000)
        libXdamage.so.1 => /nix/store/dz1f54b92qa9i8m6k7h65zsg1q4115rc-libXdamage-1.1.4/lib/libXdamage.so.1 (0x00007fbe969c9000)
        libXfixes.so.3 => /nix/store/nmc3ys4fc9hp3aqh9s07qs4hjck2f366-libXfixes-5.0.3/lib/libXfixes.so.3 (0x00007fbe967c3000)
        libX11-xcb.so.1 => /nix/store/c1giyb1n28nvfpap73c4by4syiw52jv2-libX11-1.6.5/lib/libX11-xcb.so.1 (0x00007fbe965c1000)
        libxcb-glx.so.0 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-glx.so.0 (0x00007fbe963a6000)
        libxcb-dri2.so.0 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb-dri2.so.0 (0x00007fbe961a1000)
        libXxf86vm.so.1 => /nix/store/snmmf2k7cndczw2c0bfw4yaalka5xd34-libXxf86vm-1.1.4/lib/libXxf86vm.so.1 (0x00007fbe95f9b000)
        libxcb.so.1 => /nix/store/sjr3r24v00n4lk6aamnfgp868kj75n06-libxcb-1.12/lib/libxcb.so.1 (0x00007fbe95d72000)
        libXau.so.6 => /nix/store/r052g8v6gkcadq350rvsk1126c9sxf0b-libXau-1.0.8/lib/libXau.so.6 (0x00007fbe95b6e000)
        libXdmcp.so.6 => /nix/store/md10ndmjcg549hn29pbnlypkil2sl52x-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fbe95968000)
        libdrm.so.2 => /nix/store/qi7pd1jq4i319m6xyl708jwvwa9pcz8p-libdrm-2.4.90/lib/libdrm.so.2 (0x00007fbe95756000)
        libffi.so.6 => /nix/store/jbs6zz82d59znrc53xdbmc47qvmjwjzd-libffi-3.2.1/lib/../lib64/libffi.so.6 (0x00007fbe9554d000)
        libgmodule-2.0.so.0 => /nix/store/x5qz2xrfqd89kwk1jy7ar8z6b8yasbdf-glib-2.54.3/lib/libgmodule-2.0.so.0 (0x00007fbe95349000)
        libpcre.so.1 => /nix/store/i75nslvdx1sk1p7rk0944x48spwdz3r0-pcre-8.41/lib/libpcre.so.1 (0x00007fbe950d6000)
        libresolv.so.2 => /nix/store/2kcrj1ksd2a14bm5sky182fv2xwfhfap-glibc-2.26-131/lib/libresolv.so.2 (0x00007fbe94ec0000)
        libmount.so.1 => /nix/store/d3wqif6ixs0d4p4xq3m7ryqw298aq716-util-linux-2.31.1/lib/libmount.so.1 (0x00007fbe94c6a000)
        libblkid.so.1 => /nix/store/d3wqif6ixs0d4p4xq3m7ryqw298aq716-util-linux-2.31.1/lib/libblkid.so.1 (0x00007fbe94a1c000)
        libuuid.so.1 => /nix/store/d3wqif6ixs0d4p4xq3m7ryqw298aq716-util-linux-2.31.1/lib/libuuid.so.1 (0x00007fbe94815000)
        libgsttag-1.0.so.0 => /nix/store/vspg40x7qqmrcxf99927j2x4kalli98z-gst-plugins-base-1.12.3/lib/libgsttag-1.0.so.0 (0x00007fbe945da000)
        liborc-0.4.so.0 => /nix/store/f7avws864qqcs4ywddpq77290aiy3y5d-orc-0.4.28/lib/liborc-0.4.so.0 (0x00007fbe9435d000)
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libQt5Core.so.5 => not found
        libfreetype.so.6 => /nix/store/pb9wp8y430mqvjg7lw5sp2k7r9yf9j7x-freetype-2.7.1/lib/libfreetype.so.6 (0x00007fbe940ad000)
        libgraphite2.so.3 => /nix/store/lfirgnqhdgl4zn0kp8kv003kmi4mkl44-graphite2-1.3.6/lib/libgraphite2.so.3 (0x00007fbe93e81000)
        libbz2.so.1 => /nix/store/mrphq5k83715mqjlk0vjcr3h0j7zs8ix-bzip2-1.0.6.0.1/lib/libbz2.so.1 (0x00007fbe93c71000)
```

Seems awful wrong to me.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.16.0-4-amd64, Debian GNU/Linux, 8 (jessie)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.2`
 - nixpkgs: `/home/bob/code/nixpkgs` (git repo)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41680
