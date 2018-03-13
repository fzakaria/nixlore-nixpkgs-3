From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 10:40:15 +0000
Message-ID: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I try to rebuild qt packages (e.g. qtlocation, qtmultimedia), they fail if I build them using `nix-build`:

```
% nix-build -A qt5.qtlocation ~/src/github.com/NixOS/nixpkgs --check -K
checking outputs of '/nix/store/8x4y45gfvbq9z250srx2sx47p1w99dg6-qtlocation-5.10.1.drv'...
unpacking sources
unpacking source archive /nix/store/97xjqh1vlrgws0xz5qapz13k4w9fms73-qtlocation-everywhere-src-5.10.1.tar.xz
....
qgeoshape.cpp:451:10: fatal error: moc_qgeoshape.cpp: No such file or directory
 #include "moc_qgeoshape.cpp"
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
make[2]: *** [Makefile:881: .obj/qgeoshape.o] Error 1
make[2]: Leaving directory '/build/qtlocation-everywhere-src-5.10.1/src/positioning'
make[1]: *** [Makefile:127: sub-positioning-make_first] Error 2
make[1]: Leaving directory '/build/qtlocation-everywhere-src-5.10.1/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
note: keeping build directory '/tmp/nix-build-qtlocation-5.10.1.drv-3'
builder for '/nix/store/8x4y45gfvbq9z250srx2sx47p1w99dg6-qtlocation-5.10.1.drv' failed with exit code 2
```

But if I run `genericBuild` in corresponding `nix-shell`, it builds just fine:

```
 % nix-shell -A qt5.qtlocation ~/src/github.com/NixOS/nixpkgs --pure

[nix-shell:~/tmp/qtlocation]$ genericBuild
unpacking sources
unpacking source archive /nix/store/97xjqh1vlrgws0xz5qapz13k4w9fms73-qtlocation-everywhere-src-5.10.1.tar.xz
...
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs

[nix-shell:~/tmp/qtlocation/qtlocation-everywhere-src-5.10.1]$
```

## Technical details

When I build these packages with `nix-build`, they fail with errors like this:

```
qgeoshape.cpp:451:10: fatal error: moc_qgeoshape.cpp: No such file or directory
 #include "moc_qgeoshape.cpp"
          ^~~~~~~~~~~~~~~~~~~
compilation terminated.
```

Above this I see command that should've produced this file:

```
DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT -DQT_BUILD_POSITIONING_LIB -DQT_BUILDING_QT -DQT_NO_CAST_TO_ASCII -DQT_ASCII_CAST_WARNINGS -DQT_MOC_COMPAT -DQT_USE_QSTRINGBUILDER -DQT_DEPRECATED_WARNINGS -DQT_DISABLE_DEPRECATED_BEFORE=0x050000 -DQT_NO_EXCEPTIONS -D_LARGEFILE64_SOURCE -D_LARGEFILE_SOURCE -DQT_NO_DEBUG -DQT_CORE_LIB --include .moc/moc_predefs.h -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/mkspecs/linux-g++ -I/build/qtlocation-everywhere-src-5.10.1/src/positioning -I/build/qtlocation-everywhere-src-5.10.1/src/3rdparty/clipper -I/build/qtlocation-everywhere-src-5.10.1/src/3rdparty/clip2tri -I/build/qtlocation-everywhere-src-5.10.1/include -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning/5.10.1 -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning/5.10.1/QtPositioning -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore/5.10.1 -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore/5.10.1/QtCore -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include -I/nix/store/srsdzgb5sha89xas7afprawvsrdgbsm2-libxml2-2.9.7-dev/include -I/nix/store/8bsyix63bn598h4vr6zkx9r5yhv8f13r-zlib-1.2.11-dev/include -I/nix/store/vgjgzgxiygc0spkvkp0rlx14d41yqal4-libxslt-1.1.32-dev/include -I/nix/store/0wga3v5h2r8vc05z3vpshijqz5m715sv-openssl-1.0.2n-dev/include -I/nix/store/gzcly4bpvm78alliyl8vbzjdxm3bsgfv-sqlite-3.21.0-dev/include -I/nix/store/dimi5balffxkzzzkz0vk1n8rq41mzmrz-harfbuzz-icu-1.7.1-dev/include -I/nix/store/wxmnqfysl15fbvzk3zlq37g1cf8anmc7-graphite2-1.3.6/include -I/nix/store/kwdbw37kpgym0a1bnd5yczcsxl84vya4-icu4c-59.1-dev/include -I/nix/store/dk3k1mc5imm7hvgj3w5wrk4pdl57y7im-harfbuzz-1.7.1-dev/include -I/nix/store/g5wlw7fshg23288pbqyc505vm6ilhqxm-libjpeg-turbo-1.5.3-dev/include -I/nix/store/k9fjbxm37cq6pv0m4j9hp74lg64p038z-libpng-apng-1.6.34-dev/include -I/nix/store/vaqvlcgav3ly3hdx5yvk6gssnh5b9wkb-libtiff-4.0.9-dev/include -I/nix/store/ww996cjyv9gdsfvg5v6467adp5x00fjp-xz-5.2.3-dev/include -I/nix/store/4r245j70hjdhs5n43bi00v3s4yxivwhi-pcre2-10.23-dev/include -I/nix/store/0pc7ca08jlc72qrphj8dix7q3vxwrnib-dbus-1.10.24-dev/include -I/nix/store/8ncpzbdgbwg3h8889w67fmb0ay06dpm1-expat-2.2.5-dev/include -I/nix/store/mrwb1hl55dar8f894m1yjyg6gb8c0sjv-glib-2.54.3-dev/include -I/nix/store/yb9axzdqhnamqssl2i9l8kl30x22pcb9-libffi-3.2.1-dev/include -I/nix/store/zxr2dbnrjfxlajc5r85y4rkfyzlpa779-glibc-iconv-2.26-131/include -I/nix/store/sdl8llfdw3spnl11grqxwzsls0wnshw5-systemd-237-dev/include -I/nix/store/mjd14vm0kmbya4zxniim8f2xby4ymxsc-fontconfig-2.12.1-dev/include -I/nix/store/9yksdd65yard03m7ads6mysrxgnnmdss-freetype-2.7.1-dev/include -I/nix/store/yhzxhwikm403q7m01g63rr0rzvrsg825-bzip2-1.0.6.0.1-dev/include -I/nix/store/0gc554j89skias9cbl4vssjj5wwppg17-libX11-1.6.5-dev/include -I/nix/store/z1zcy1jj3qhhsb1qfdwajf7rfilhnsyn-libxcb-1.12-dev/include -I/nix/store/sl5cjzdpd2vk1lam52sxh4nyqa6s72zl-xproto-7.0.31/include -I/nix/store/8rw2fvr5xrmc8ri0i7l2v1fvabkp18r8-kbproto-1.0.7/include -I/nix/store/gzjha6bwkcsicyi87ghwhhzfwmxx24qy-libXcomposite-0.4.4-dev/include -I/nix/store/j7gnlw6q9pml9kszm3cawwf91pm1mi66-libXfixes-5.0.2-dev/include -I/nix/store/jwbfi28vwyzjijr50zbkb98q7xa3zvij-fixesproto-5.0/include -I/nix/store/j38nc3a31ship4vznz5q33hizngifgbv-xextproto-7.3.0/include -I/nix/store/xrdpdcidbngwwwia41ads3rlhxnv3xnv-compositeproto-0.4.2/include -I/nix/store/2as4dsl4rb8yq96y15rrad2fx6ijcdm5-libXext-1.3.3-dev/include -I/nix/store/pfldr84r68dg1rybrrfl7l03jhws4ph1-libXau-1.0.8-dev/include -I/nix/store/bqqw2i0phvf0pkrfmkh0lk9qa8hblx31-libXi-1.7.9-dev/include -I/nix/store/fss7sk3lrr4v19qp3h5narp4xlyrzps6-inputproto-2.3.2/include -I/nix/store/x9fc2wqjhqmb9cmn1y4219a72j77zkcp-libXrender-0.9.10-dev/include -I/nix/store/k4wb4vyja1dcjqxpfgvzznwhg30nvhkp-renderproto-0.11.1/include -I/nix/store/wvrg44x4f393s4g689q1yv58473nvmfj-libxkbcommon-0.7.2-dev/include -I/nix/store/0yl66ci0msriryd1a21j033wwm7blijp-xcb-util-0.4.0-dev/include -I/nix/store/49wshbv121ldr8fdndx8zqrih1ypww41-xcb-util-image-0.4.0-dev/include -I/nix/store/y28c7j0jpshhh2xkswnr97ww7dgj6m1k-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/97w0l14k3blvwnj25xsdk16r3r5rk6m7-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/5d8iwz4fnq745c7jmgnj88r9yx7k5vj0-xcb-util-wm-0.4.1-dev/include -I/nix/store/y42ar31cdxac3665kqshps55fnj3d3wh-mesa-noglu-17.3.3-dev/include -I/nix/store/gk6zg2b4f6f02mg3ny32vb9gqbsfa4bx-libXdamage-1.1.4-dev/include -I/nix/store/2ym5x49h8fjyghjbzg3b0krcz0kqiswa-damageproto-1.2.1/include -I/nix/store/vabl04b4q87cm0m6psnp1xj17yg4j3lv-libXxf86vm-1.1.4-dev/include -I/nix/store/gsdakxyxgzb2j0fch1hgb9zq8cppasxa-xf86vidmodeproto-2.3.1/include -I/nix/store/10zl5galwmlvm4pjamd0w3z65ia2lg70-libdrm-2.4.89-dev/include -I/nix/store/7m2gm0bch4fz44ynhsrg698q6sjjjvzh-qtmultimedia-5.10.1-dev/include -I/nix/store/sy30fj21glx4pqdnz49w0ax6w7j0fwlr-qtdeclarative-5.10.1-dev/include -I/nix/store/3mg2j43822970xdha06p9wzh2pwgli56-qtsvg-5.10.1-dev/include -I/nix/store/kchqlw0pwihmh75cjji5gi32xy48phwk-qtxmlpatterns-5.10.1-dev/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0 -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0/backward -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include-fixed -I/nix/store/p85kjy91dfvs4in358zyfxlksvibw0zn-glibc-2.26-131-dev/include qgeoshape.h -o .moc/moc_qgeoshape.cpp
/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash: DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT: command not found
make[2]: [Makefile:656: .moc/moc_qgeoshape.cpp] Error 127 (ignored)
```

So it should've called `moc`, but instead just called its args without `moc` in front. Looking at corresponding Makefile I see this clause:

```makefile
.moc/moc_qgeoshape.cpp: ../../include/QtPositioning/QGeoCoordinate \
                ../../include/QtPositioning/qgeocoordinate.h \
                qgeocoordinate.h \
                ../../include/QtPositioning/qpositioningglobal.h \
                qpositioningglobal.h \
                qgeoshape.h \
                .moc/moc_predefs.h
        $(DEFINES) --include .moc/moc_predefs.h -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/mkspecs/linux-g++ -I/build/qtlocation-everywhere-src-5.10.1/src/positioning -I/build/qtlocation-everywhere-src-5.10.1/src/3rdparty/clipper -I/build/qtlocation-everywhere-src-5.10.1/src/3rdparty/clip2tri -I/build/qtlocation-everywhere-src-5.10.1/include -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning/5.10.1 -I/build/qtlocation-everywhere-src-5.10.1/include/QtPositioning/5.10.1/QtPositioning -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore/5.10.1 -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore/5.10.1/QtCore -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include/QtCore -I/nix/store/w68c6s4vmhamcpj5bnm7gs8w6imn9igl-qtbase-5.10.1-dev/include -I/nix/store/srsdzgb5sha89xas7afprawvsrdgbsm2-libxml2-2.9.7-dev/include -I/nix/store/8bsyix63bn598h4vr6zkx9r5yhv8f13r-zlib-1.2.11-dev/include -I/nix/store/vgjgzgxiygc0spkvkp0rlx14d41yqal4-libxslt-1.1.32-dev/include -I/nix/store/0wga3v5h2r8vc05z3vpshijqz5m715sv-openssl-1.0.2n-dev/include -I/nix/store/gzcly4bpvm78alliyl8vbzjdxm3bsgfv-sqlite-3.21.0-dev/include -I/nix/store/dimi5balffxkzzzkz0vk1n8rq41mzmrz-harfbuzz-icu-1.7.1-dev/include -I/nix/store/wxmnqfysl15fbvzk3zlq37g1cf8anmc7-graphite2-1.3.6/include -I/nix/store/kwdbw37kpgym0a1bnd5yczcsxl84vya4-icu4c-59.1-dev/include -I/nix/store/dk3k1mc5imm7hvgj3w5wrk4pdl57y7im-harfbuzz-1.7.1-dev/include -I/nix/store/g5wlw7fshg23288pbqyc505vm6ilhqxm-libjpeg-turbo-1.5.3-dev/include -I/nix/store/k9fjbxm37cq6pv0m4j9hp74lg64p038z-libpng-apng-1.6.34-dev/include -I/nix/store/vaqvlcgav3ly3hdx5yvk6gssnh5b9wkb-libtiff-4.0.9-dev/include -I/nix/store/ww996cjyv9gdsfvg5v6467adp5x00fjp-xz-5.2.3-dev/include -I/nix/store/4r245j70hjdhs5n43bi00v3s4yxivwhi-pcre2-10.23-dev/include -I/nix/store/0pc7ca08jlc72qrphj8dix7q3vxwrnib-dbus-1.10.24-dev/include -I/nix/store/8ncpzbdgbwg3h8889w67fmb0ay06dpm1-expat-2.2.5-dev/include -I/nix/store/mrwb1hl55dar8f894m1yjyg6gb8c0sjv-glib-2.54.3-dev/include -I/nix/store/yb9axzdqhnamqssl2i9l8kl30x22pcb9-libffi-3.2.1-dev/include
-I/nix/store/zxr2dbnrjfxlajc5r85y4rkfyzlpa779-glibc-iconv-2.26-131/include -I/nix/store/sdl8llfdw3spnl11grqxwzsls0wnshw5-systemd-237-dev/include -I/nix/store/mjd14vm0kmbya4zxniim8f2xby4ymxsc-fontconfig-2.12.1-dev/include
-I/nix/store/9yksdd65yard03m7ads6mysrxgnnmdss-freetype-2.7.1-dev/include -I/nix/store/yhzxhwikm403q7m01g63rr0rzvrsg825-bzip2-1.0.6.0.1-dev/include -I/nix/store/0gc554j89skias9cbl4vssjj5wwppg17-libX11-1.6.5-dev/include -I/nix/store/z1zcy1jj3qhhsb1qfdwajf7rfilhnsyn-libxcb-1.12-dev/include -I/nix/store/sl5cjzdpd2vk1lam52sxh4nyqa6s72zl-xproto-7.0.31/include -I/nix/store/8rw2fvr5xrmc8ri0i7l2v1fvabkp18r8-kbproto-1.0.7/include -I/nix/store/gzjha6bwkcsicyi87ghwhhzfwmxx24qy-libXcomposite-0.4.4-dev/include -I/nix/store/j7gnlw6q9pml9kszm3cawwf91pm1mi66-libXfixes-5.0.2-dev/include -I/nix/store/jwbfi28vwyzjijr50zbkb98q7xa3zvij-fixesproto-5.0/include -I/nix/store/j38nc3a31ship4vznz5q33hizngifgbv-xextproto-7.3.0/include -I/nix/store/xrdpdcidbngwwwia41ads3rlhxnv3xnv-compositeproto-0.4.2/include -I/nix/store/2as4dsl4rb8yq96y15rrad2fx6ijcdm5-libXext-1.3.3-dev/include -I/nix/store/pfldr84r68dg1rybrrfl7l03jhws4ph1-libXau-1.0.8-dev/include -I/nix/store/bqqw2i0phvf0pkrfmkh0lk9qa8hblx31-libXi-1.7.9-dev/include -I/nix/store/fss7sk3lrr4v19qp3h5narp4xlyrzps6-inputproto-2.3.2/include -I/nix/store/x9fc2wqjhqmb9cmn1y4219a72j77zkcp-libXrender-0.9.10-dev/include -I/nix/store/k4wb4vyja1dcjqxpfgvzznwhg30nvhkp-renderproto-0.11.1/include -I/nix/store/wvrg44x4f393s4g689q1yv58473nvmfj-libxkbcommon-0.7.2-dev/include -I/nix/store/0yl66ci0msriryd1a21j033wwm7blijp-xcb-util-0.4.0-dev/include -I/nix/store/49wshbv121ldr8fdndx8zqrih1ypww41-xcb-util-image-0.4.0-dev/include -I/nix/store/y28c7j0jpshhh2xkswnr97ww7dgj6m1k-xcb-util-keysyms-0.4.0-dev/include -I/nix/store/97w0l14k3blvwnj25xsdk16r3r5rk6m7-xcb-util-renderutil-0.3.9-dev/include -I/nix/store/5d8iwz4fnq745c7jmgnj88r9yx7k5vj0-xcb-util-wm-0.4.1-dev/include -I/nix/store/y42ar31cdxac3665kqshps55fnj3d3wh-mesa-noglu-17.3.3-dev/include -I/nix/store/gk6zg2b4f6f02mg3ny32vb9gqbsfa4bx-libXdamage-1.1.4-dev/include -I/nix/store/2ym5x49h8fjyghjbzg3b0krcz0kqiswa-damageproto-1.2.1/include -I/nix/store/vabl04b4q87cm0m6psnp1xj17yg4j3lv-libXxf86vm-1.1.4-dev/include -I/nix/store/gsdakxyxgzb2j0fch1hgb9zq8cppasxa-xf86vidmodeproto-2.3.1/include -I/nix/store/10zl5galwmlvm4pjamd0w3z65ia2lg70-libdrm-2.4.89-dev/include -I/nix/store/7m2gm0bch4fz44ynhsrg698q6sjjjvzh-qtmultimedia-5.10.1-dev/include -I/nix/store/sy30fj21glx4pqdnz49w0ax6w7j0fwlr-qtdeclarative-5.10.1-dev/include -I/nix/store/3mg2j43822970xdha06p9wzh2pwgli56-qtsvg-5.10.1-dev/include -I/nix/store/kchqlw0pwihmh75cjji5gi32xy48phwk-qtxmlpatterns-5.10.1-dev/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0 -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0/x86_64-unknown-linux-gnu -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include/c++/7.3.0/backward -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/include -I/nix/store/bm7pb1s7rx1ad80706b5xqrznq7fgpgx-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/include-fixed -I/nix/store/p85kjy91dfvs4in358zyfxlksvibw0zn-glibc-2.26-131-dev/include qgeoshape.h -o .moc/moc_qgeoshape.cpp
```

So it seems it didn't substitute `moc` call properly, so command line started with `-DQT_NO_NARROWING_CONVERSIONS_IN_CONNECT` and so `make` dropped leading `-` and ignored resulting failure.

Digging deeper, I added `qmakeFlags = [ "-d" ];` to `pkgs/development/libraries/qt-5/modules/qtlocation.nix` and from resulting logs I can see that when I build with `nix-build`, `qmake` fails to find `moc` binary because shell that is being run doesn't have `command` builtin:

```
DEBUG 1: /nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/mkspecs/features/qt_functions.prf:72: calling built-in $$system("command -v moc")
sh: command: not found
DEBUG 1: /nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/mkspecs/features/qt_functions.prf:72: cmd :=
```

while in nix-shell it works fine:

```
DEBUG 1: /nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/mkspecs/features/qt_functions.prf:72: calling built-in $$system("command -v moc")
DEBUG 1: /nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/mkspecs/features/qt_functions.prf:72: cmd := /nix/store/gfnlb4vixsnlzh0s429c7nk247zf3xni-qtbase-5.10.1-dev/bin/moc
```

So it seems there's some difference between shell in `nix-shell` and `nix-build`.

I've tried to compare `env-vars` from both builds, found that only these vars are new or different in `nix-shell`:

```sh
declare -x DISPLAY=":0.0"
declare -x HOME="/home/yorik"
declare -x IN_NIX_SHELL="pure"
declare -x LOGNAME="yorik"
declare -x NIX_BUILD_TOP="/run/user/1000"
declare -x OLDPWD
declare -x PAGER="less"
declare -x SHLVL="3"
declare -x SOURCE_DATE_EPOCH="1"
#declare -x SSL_CERT_FILE="/no-cert-file.crt" - missing in nix-shell, present in nix-build
declare -x TEMP="/run/user/1000"
declare -x TEMPDIR="/run/user/1000"
declare -x TERM="tmux-256color"
declare -x TMP="/run/user/1000"
declare -x TMPDIR="/run/user/1000"
declare -x USER="yorik"
declare -x __ETC_PROFILE_SOURCED="1"
```

When I changed all these vars in nix-shell appropriately, nothing changed.

### System information

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3149.ae0b65aacc6 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes` (tried without, same result)
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-17.09.3149.ae0b65aacc6"`
 - channels(yorik): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36903
