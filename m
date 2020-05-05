From: "simonvpe" <simonvpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install steam
Date: Tue, 05 May 2020 06:44:01 +0000
Message-ID: <86892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86892
X-GitHub-Login: simonvpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot install steam, neither with stable nor unstable channels.

```
$ sudo nix-channel --list
nixos https://nixos.org/channels/nixos-20.03
```

```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev
copying path '/nix/store/0rbnlnd1pvlpii8p72ybvvg672j2wc2f-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.32, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76"`
 - channels(starlord): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

```
$ nix-env -i steam
installing 'steam'
these derivations will be built:
  /nix/store/1lcbg4qsbh8cmhvd68l15qk0d1klvgsf-zenity.deb.drv
  /nix/store/7d85d93vv42hrx9mavl18asrzzhnyh96-steamrt-legacy.deb.drv
  /nix/store/hm6rq9njy5n46jymamvm7pmhbi2sm7f0-zlib1g.deb.drv
  /nix/store/m819sk91k7njqk46ci0c8flzbn7vjx0n-zenity-common.deb.drv
  /nix/store/vp97d85zqdhd44c8faaqsyp0cvyhgsjg-nvidia-cg-toolkit.deb.drv
  /nix/store/095gf8q0jb3w7ccc9ahwklxy479h6n70-steam-runtime.json.drv
  /nix/store/75d777iiv8pjgbp88spp7m8x575nmx6h-zenity.deb.drv
  /nix/store/hqzap4yia23s4dlv3n1l1p3y1yzj6qn1-steamrt-libs.deb.drv
  /nix/store/hv1prl4a9mqzb8bqks08kb538y8s4irb-zenity-common.deb.drv
  /nix/store/p6v4b9xqk0qdjx8pgl6qch53pk0c86kf-zlib1g.deb.drv
  /nix/store/vrqgnpjx8140z1sdiw5j95y8h4fil3nr-nvidia-cg-toolkit.deb.drv
  /nix/store/xxwnggv14cl6qwr12c9vchnnnj20l68s-steamrt-legacy.deb.drv
  /nix/store/zwv5c13gavxfz2dfhr9ni4xi7dj9wl78-steam-runtime.json.drv
  /nix/store/z0m1yj7pr1z23ipi1w5fwvqx835yl1sr-steam-runtime-2016-08-13.drv
  /nix/store/iiksnic4mbpm7c0738gzkcx2022m2a63-steam-runtime-wrapped.drv
  /nix/store/arx2dn8yjw21nsz4y8mrgdj6p6n09gly-steam_1.0.0.61.tar.gz.drv
  /nix/store/zmb0p31sg1d1qm9yclm528kk2xlz30n8-steam-original-1.0.0.61.drv
  /nix/store/82pa392kga07cl6s6vwqfm4ljfm66dbp-steam-usr-target.drv
  /nix/store/w3749xmqdv548q6pc54pbj84gcbss1f2-steam-runtime-2016-08-13.drv
  /nix/store/rr7xhv5nxzbk0sjbf1zchwz2b1hl149h-steam-runtime-wrapped.drv
  /nix/store/f0ys18rv4drs9apgv05b8llp1z5idgga-steam-usr-multi.drv
  /nix/store/q1x50wq9aqvbisk24h7ahhkskmsnvffw-steam-fhs.drv
  /nix/store/igclwlny7pxqkz4ybzph9fxifgwhx487-steam-init.drv
  /nix/store/460556ra7q307mxc3m1rar6i6gzkpbak-steam.drv
building '/nix/store/arx2dn8yjw21nsz4y8mrgdj6p6n09gly-steam_1.0.0.61.tar.gz.drv'...
building '/nix/store/vp97d85zqdhd44c8faaqsyp0cvyhgsjg-nvidia-cg-toolkit.deb.drv'...
building '/nix/store/vrqgnpjx8140z1sdiw5j95y8h4fil3nr-nvidia-cg-toolkit.deb.drv'...
building '/nix/store/7d85d93vv42hrx9mavl18asrzzhnyh96-steamrt-legacy.deb.drv'...
building '/nix/store/xxwnggv14cl6qwr12c9vchnnnj20l68s-steamrt-legacy.deb.drv'...
building '/nix/store/hqzap4yia23s4dlv3n1l1p3y1yzj6qn1-steamrt-libs.deb.drv'...
building '/nix/store/hv1prl4a9mqzb8bqks08kb538y8s4irb-zenity-common.deb.drv'...
building '/nix/store/1lcbg4qsbh8cmhvd68l15qk0d1klvgsf-zenity.deb.drv'...
building '/nix/store/75d777iiv8pjgbp88spp7m8x575nmx6h-zenity.deb.drv'...
building '/nix/store/hm6rq9njy5n46jymamvm7pmhbi2sm7f0-zlib1g.deb.drv'...
building '/nix/store/p6v4b9xqk0qdjx8pgl6qch53pk0c86kf-zlib1g.deb.drv'...
waiting for locks or build slots...

trying http://repo.steampowered.com/steam/pool/steam/s/steam/steam_1.0.0.61.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/n/nvidia-cg-toolkit/nvidia-cg-toolkit_3.0.0016-0ubuntu1+srt6_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/s/steamrt/steamrt-legacy_1.20190624.0+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/z/zenity/zenity-common_3.4.0-0ubuntu4+steamrt2+srt6_all.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/n/nvidia-cg-toolkit/nvidia-cg-toolkit_3.0.0016-0ubuntu1+srt6_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/s/steamrt/steamrt-legacy_1.20190624.0+srt1_i386.deb

trying http://repo.steampowered.com/steamrt/pool/main/s/steamrt/steamrt-libs_1.20190624.0+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/z/zenity/zenity_3.4.0-0ubuntu4+steamrt2+srt6_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/z/zenity/zenity_3.4.0-0ubuntu4+steamrt2+srt6_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/z/zlib/zlib1g_1.2.3.4.dfsg-3ubuntu4+srt7_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://repo.steampowered.com/steamrt/pool/main/z/zlib/zlib1g_1.2.3.4.dfsg-3ubuntu4+srt7_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 73686  100 73686    0     0   529k      0 --:--:-- --:--:-- --:--:--  529k
100 2808k  100 2808k    0     0  6052k      0 --:--:-- --:--:-- --:--:-- 6039k
100 72610  100 72610    0     0   345k      0 --:--:-- --:--:-- --:--:--  345k
building '/nix/store/zmb0p31sg1d1qm9yclm528kk2xlz30n8-steam-original-1.0.0.61.drv'...
unpacking sources
unpacking source archive /nix/store/qcrxlr9sh1crkywwn8rh4ma415k6cf0g-steam_1.0.0.61.tar.gz
source root is steam
setting SOURCE_DATE_EPOCH to timestamp 1554914951 of file steam/bootstraplinux_ubuntu12_32.tar.xz
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/9si14qjcz8072c0v42zbkglq08s2cg04-bash-4.4-p23/bin/bash DESTDIR=\$\(out\) PREFIX=
Run steam with "./steam" or install it with "sudo make install"
installing
install flags: SHELL=/nix/store/9si14qjcz8072c0v42zbkglq08s2cg04-bash-4.4-p23/bin/bash DESTDIR=\$\(out\) PREFIX= install
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/bin/
install -p -m 755 steam /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/bin/
install -p -m 755 steamdeps /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/bin/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/doc/steam/
install -p -m 644 README steam_subscriber_agreement.txt /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/doc/steam/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/man/man6/
install -m 644 steam.6 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/man/man6/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/16x16/apps/
install -p -m 644 icons/16/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/16x16/apps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/24x24/apps/
install -p -m 644 icons/24/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/24x24/apps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/256x256/apps/
install -p -m 644 icons/256/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/256x256/apps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/32x32/apps/
install -p -m 644 icons/32/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/32x32/apps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/48x48/apps/
install -p -m 644 icons/48/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/icons/hicolor/48x48/apps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/pixmaps/
install -p -m 644 icons/48/steam.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/pixmaps/
install -p -m 644 icons/48/steam_tray_mono.png /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/pixmaps/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/lib/steam/
install -p -m 644 bootstraplinux_ubuntu12_32.tar.xz /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/lib/steam/
install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/applications/
install -p -m 644 steam.desktop /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/applications/
if [ -d /etc/apt ]; then \
        install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/etc/apt/sources.list.d/; \
        install -p -m 644 steam.list /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/etc/apt/sources.list.d/; \
        install -d -m 700 /build/steam/gpg; \
        gpg --homedir=/build/steam/gpg --no-default-keyring --keyring=/build/steam/steam.gpg --import steam-key.asc; \
        install -d -m 755 /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/etc/apt/trusted.gpg.d/; \
        install -p -m 644 steam.gpg /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/etc/apt/trusted.gpg.d/; \
        rm -rf /build/steam/steam.gpg* /build/steam/gpg; \
fi
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61
gzipping man pages under /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/share/man/
strip is /nix/store/nyhj00w339gk2gaj3faz70gjrnbmam8v-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/lib  /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/bin
patching script interpreter paths in /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61
/nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61/bin/steam: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9si14qjcz8072c0v42zbkglq08s2cg04-bash-4.4-p23/bin/bash"
checking for references to /build/ in /nix/store/fq0kjflfivv23f6ry1q55q5si3gg69m7-steam-original-1.0.0.61...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/s/steamrt/steamrt-legacy_1.20190624.0+srt1_i386.deb

trying https://public.abbradar.moe/steamrt/pool/main/s/steamrt/steamrt-legacy_1.20190624.0+srt1_amd64.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/s/steamrt/steamrt-libs_1.20190624.0+srt1_amd64.deb
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/z/zenity/zenity-common_3.4.0-0ubuntu4+steamrt2+srt6_all.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/z/zenity/zenity_3.4.0-0ubuntu4+steamrt2+srt6_i386.deb
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4512  100  4512    0     0  26541      0 --:--:-- --:--:-- --:--:-- 26541
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found

trying https://public.abbradar.moe/steamrt/pool/main/z/zenity/zenity_3.4.0-0ubuntu4+steamrt2+srt6_amd64.deb
100  4514  100  4514    0     0  25942      0 --:--:-- --:--:-- --:--:-- 25942
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5450  100  5450    0     0  31502      0 --:--:-- --:--:-- --:--:-- 31321
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download zenity-common.deb from any mirror
builder for '/nix/store/hv1prl4a9mqzb8bqks08kb538y8s4irb-zenity-common.deb.drv' failed with exit code 1
cannot build derivation '/nix/store/zwv5c13gavxfz2dfhr9ni4xi7dj9wl78-steam-runtime.json.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z0m1yj7pr1z23ipi1w5fwvqx835yl1sr-steam-runtime-2016-08-13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/iiksnic4mbpm7c0738gzkcx2022m2a63-steam-runtime-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/82pa392kga07cl6s6vwqfm4ljfm66dbp-steam-usr-target.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q1x50wq9aqvbisk24h7ahhkskmsnvffw-steam-fhs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/igclwlny7pxqkz4ybzph9fxifgwhx487-steam-init.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/460556ra7q307mxc3m1rar6i6gzkpbak-steam.drv': 1 dependencies couldn't be built
error: build of '/nix/store/460556ra7q307mxc3m1rar6i6gzkpbak-steam.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86892
