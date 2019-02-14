From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode does not build (declarative installation)
Date: Thu, 14 Feb 2019 21:58:32 +0000
Message-ID: <55790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55790
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`vscode` does not build (declarative installation):
```
[ryan@nixos:/etc/nixos]$ nixos-rebuild build
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/2ifzasrwaws3nfz7rmr04pl70naisvhp-VSCode_1.30.2_linux-x64.tar.gz.drv
  /nix/store/l6dlhl3jiqsn90kwffr6dys5vqbq1i90-code.desktop.drv
  /nix/store/mn6gvx3yh6hvim80sy5klx2sc7vdgmv7-vscode-1.30.2.drv
  /nix/store/1gvf2s7rh31d9505fikrmyf8rz8czk5f-system-path.drv
  /nix/store/78kdfp7a8b1p3hxr4j9l0p8lp9d3h3z0-unit-console-getty.service-disabled.drv
  /nix/store/vpdvzgx6gksdd9d5yamaznxdp88vbgmy-dbus-catalog.xml.drv
  /nix/store/wyhzdpsg96nqan3qik6phmjx3jvsnzss-dbus-1.drv
  /nix/store/f0ynibw8qygwfjl0b837xh3kbpav0k0i-unit-dbus.service.drv
  /nix/store/n4qyp0sbsap6jad9hk6kyl5y7hki3g17-user-units.drv
  /nix/store/8whnafmf02diz71fay1fhq6s7rvr7gfq-unit-systemd-fsck-.service.drv
  /nix/store/mhqmaj9i5gyjz2kb47h3m9s0sms7r8w3-unit-polkit.service.drv
  /nix/store/ry46syy8g0hp06j3sd2cbm6apr21z4ly-unit-dbus.service.drv
  /nix/store/p006jghrfi2xh76pfhng389p87rk2r91-system-units.drv
  /nix/store/7n80z3sfa9cxvqhlxw9v6v2jwb6z2hkk-etc.drv
  /nix/store/8f64p7awjf5kpd6y88r3gz5b5l90kz02-stage-2-init.sh.drv
  /nix/store/smgqc1a3gp6h9w5gv9g4w7ih3z0vzd7x-nixos-system-nixos-18.09.2108.8008d0bbc69.drv
these paths will be fetched (22.33 MiB download, 231.97 MiB unpacked):
  /nix/store/4d4sx32kxzq6vhbgc89wngwyvcyccki7-curl-7.62.0-dev
  /nix/store/5c5vbvcybxllw3jdwzm1s0gx7j1464rc-binutils-wrapper-2.30
  /nix/store/5vyv136pqs75pj0b8vcpdyc03dmn9p0n-binutils-2.30
  /nix/store/6xgvgkm0lal8v5nkqsrzjk5b6qjdwzbl-nghttp2-1.32.0
  /nix/store/6z7g4r2cr613vqdbz2h9mx25hqi2kq9x-lndir-1.0.3
  /nix/store/8bcrrip4h1c720qrlh30571rn159h0hn-libssh2-1.8.0-dev
  /nix/store/8m2ld502dsx6rbsvv05597qzxha4cnc1-gnumake-4.2.1
  /nix/store/a2r3mx450ndsqiky685qp8d0ljsw0bx8-paxctl-0.9
  /nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux
  /nix/store/ag5l522f56gcms3smqn56r766irpv5wc-libsecret-0.18.5-dev
  /nix/store/cy3x06bfplivhrvx6rf7vkszx81c09nn-gcc-wrapper-7.3.0
  /nix/store/gbh2x5559wxngaxmchaanwkdik8p0yzs-libxslt-1.1.32-bin
  /nix/store/gsbad1n4gsb6n4kcw4zvxza8f0lj31d6-hook
  /nix/store/jpasp3hb8jjdw9gyr9gp7ha8ykl0a574-libev-4.24
  /nix/store/lcla0j11fdkndzyg15gxm4nv5f2jh0s6-libxkbfile-1.0.9-dev
  /nix/store/mkaimbhwa077dsnrw91mq5hmz60bmbix-mirrors-list
  /nix/store/nq8ay9d0pgd7hysqmmsmzk8wajcsdc3x-desktop-file-utils-0.23
  /nix/store/pbialxlmhn7n08782nwrzi1hll9kk4dh-nghttp2-1.32.0-dev
  /nix/store/ps577kng0c652r6c4xks9jv5mksdxgyp-patchelf-0.9
  /nix/store/r23mm8zrxfr066cml8d99n4lw3whi4nm-stdenv-linux
  /nix/store/svlpw8vai1kkg5n3f9pxqd2jgk35xxlp-hook
  /nix/store/visxjnvbf75z692swdrzsck3625hg8q4-hook
  /nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params
  /nix/store/x27vla61575hln64jkmf1bhgssywvdbx-c-ares-1.14.0
  /nix/store/xbxabhr44naykgf768533sijfcamkyr9-texinfo-6.5
  /nix/store/y4ninqx0kb4wy89liyka5yaj54kdw47s-nghttp2-1.32.0-bin
  /nix/store/yvcn7mhya4pxic8dmgs4kvr5yqac20bh-libgnome-keyring-3.12.0
copying path '/nix/store/8m2ld502dsx6rbsvv05597qzxha4cnc1-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/a2r3mx450ndsqiky685qp8d0ljsw0bx8-paxctl-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/ps577kng0c652r6c4xks9jv5mksdxgyp-patchelf-0.9' from 'https://cache.nixos.org'...
copying path '/nix/store/6z7g4r2cr613vqdbz2h9mx25hqi2kq9x-lndir-1.0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/nq8ay9d0pgd7hysqmmsmzk8wajcsdc3x-desktop-file-utils-0.23' from 'https://cache.nixos.org'...
copying path '/nix/store/xbxabhr44naykgf768533sijfcamkyr9-texinfo-6.5' from 'https://cache.nixos.org'...
copying path '/nix/store/gbh2x5559wxngaxmchaanwkdik8p0yzs-libxslt-1.1.32-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/gsbad1n4gsb6n4kcw4zvxza8f0lj31d6-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/5vyv136pqs75pj0b8vcpdyc03dmn9p0n-binutils-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/x27vla61575hln64jkmf1bhgssywvdbx-c-ares-1.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/vnqkf6mb6ja0lrfb9frvhnlr3pfs2sfr-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/jpasp3hb8jjdw9gyr9gp7ha8ykl0a574-libev-4.24' from 'https://cache.nixos.org'...
copying path '/nix/store/visxjnvbf75z692swdrzsck3625hg8q4-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/yvcn7mhya4pxic8dmgs4kvr5yqac20bh-libgnome-keyring-3.12.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ag5l522f56gcms3smqn56r766irpv5wc-libsecret-0.18.5-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8bcrrip4h1c720qrlh30571rn159h0hn-libssh2-1.8.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/lcla0j11fdkndzyg15gxm4nv5f2jh0s6-libxkbfile-1.0.9-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/mkaimbhwa077dsnrw91mq5hmz60bmbix-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/6xgvgkm0lal8v5nkqsrzjk5b6qjdwzbl-nghttp2-1.32.0' from 'https://cache.nixos.org'...
copying path '/nix/store/r23mm8zrxfr066cml8d99n4lw3whi4nm-stdenv-linux' from 'https://cache.nixos.org'...
copying path '/nix/store/svlpw8vai1kkg5n3f9pxqd2jgk35xxlp-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/y4ninqx0kb4wy89liyka5yaj54kdw47s-nghttp2-1.32.0-bin' from 'https://cache.nixos.org'...
building '/nix/store/vpdvzgx6gksdd9d5yamaznxdp88vbgmy-dbus-catalog.xml.drv'...
building '/nix/store/8f64p7awjf5kpd6y88r3gz5b5l90kz02-stage-2-init.sh.drv'...
building '/nix/store/78kdfp7a8b1p3hxr4j9l0p8lp9d3h3z0-unit-console-getty.service-disabled.drv'...
copying path '/nix/store/pbialxlmhn7n08782nwrzi1hll9kk4dh-nghttp2-1.32.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/4d4sx32kxzq6vhbgc89wngwyvcyccki7-curl-7.62.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/2ifzasrwaws3nfz7rmr04pl70naisvhp-VSCode_1.30.2_linux-x64.tar.gz.drv'...

trying https://vscode-update.azurewebsites.net/1.30.2/linux-x64/stable
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   183  100   183    0     0    377      0 --:--:-- --:--:-- --:--:--   377
copying path '/nix/store/5c5vbvcybxllw3jdwzm1s0gx7j1464rc-binutils-wrapper-2.30' from 'https://cache.nixos.org'...
copying path '/nix/store/cy3x06bfplivhrvx6rf7vkszx81c09nn-gcc-wrapper-7.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/a6rf8a474z5y01w4ld2v54d24kyqcxag-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/l6dlhl3jiqsn90kwffr6dys5vqbq1i90-code.desktop.drv'...
100   130  100   130    0     0    137      0 --:--:-- --:--:-- --:--:--   833
100 61.9M  100 61.9M    0     0  7319k      0  0:00:08  0:00:08 --:--:-- 8569k
building '/nix/store/mn6gvx3yh6hvim80sy5klx2sc7vdgmv7-vscode-1.30.2.drv'...
unpacking sources
unpacking source archive /nix/store/y6ihaqdpr20s7igfn3awv10czvp42kp6-VSCode_1.30.2_linux-x64.tar.gz
source root is VSCode-linux-x64
setting SOURCE_DATE_EPOCH to timestamp 1546901554 of file VSCode-linux-x64/resources/app/extensions/ms-vscode.references-view/tsconfig.json
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/code
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-sqlite3/build/Release/sqlite.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/keytar/build/Release/keytar.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/pty.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/oniguruma/build/Release/onig_scanner.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/spdlog/build/Release/spdlog.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-watchdog/build/Release/watchdog.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-is-elevated/build/Release/is-elevated.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-ripgrep/bin/rg
cannot find section .dynamic
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/vscode-nsfw/build/Release/nsfw.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/vsda/build/Release/vsda.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/gc-signals/build/Release/gcsignals.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/node_modules.asar.unpacked/native-keymap/build/Release/keymapping.node
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/libffmpeg.so
shrinking /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/libnode.so
strip is /nix/store/5vyv136pqs75pj0b8vcpdyc03dmn9p0n-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib  /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/bin
patching script interpreter paths in /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/out/vs/base/node/cpuUsage.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/out/vs/base/node/terminateProcess.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/extensions/git/dist/askpass.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/sh"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/extensions/git/dist/askpass-empty.sh: interpreter directive changed from "/bin/sh" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/sh"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/extensions/ms-vscode.node-debug/dist/terminateProcess.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/extensions/ms-vscode.node-debug2/src/terminateProcess.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/resources/app/extensions/ms-vscode.node-debug2/out/src/terminateProcess.sh: interpreter directive changed from "/bin/bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
/nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/lib/vscode/bin/code: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/b9p787yqaqi313l9rr0491igjwyzqfmw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2...
cannot find section .dynamic
Wrapping program /nix/store/jcqnc7h5by2569bxghhg65bbc735rss4-vscode-1.30.2/bin/code
building '/nix/store/1gvf2s7rh31d9505fikrmyf8rz8czk5f-system-path.drv'...
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png'
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png'
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz'
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png'
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png'
collision between `/nix/store/qgha674lif2qriapm4k4rny8hqzg5bxy-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/128x128/apps/phonon-gstreamer.png'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/22x22/apps/phonon-gstreamer.png'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/scalable/apps/phonon-gstreamer.svgz'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/48x48/apps/phonon-gstreamer.png'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/64x64/apps/phonon-gstreamer.png'
collision between `/nix/store/5sfkshp6lx9aypgrpmvr55kyvf7ackiy-phonon-backend-gstreamer-qt4-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png' and `/nix/store/847b5z833s604rqnv2bfkfclvjb861s6-phonon-backend-gstreamer-qt5-4.9.0/share/icons/hicolor/16x16/apps/phonon-gstreamer.png'
collision between `/nix/store/v7lqcna63kxi5s520r931py52nlgy0ac-systemd-239.20190110/sbin/resolvconf' and `/nix/store/62lsv78f6nl3kdsghqb3xmcfaia1dq1f-openresolv-3.9.0/sbin/resolvconf'
collision between `/nix/store/v7lqcna63kxi5s520r931py52nlgy0ac-systemd-239.20190110/bin/resolvconf' and `/nix/store/62lsv78f6nl3kdsghqb3xmcfaia1dq1f-openresolv-3.9.0/bin/resolvconf'
created 23810 symlinks in user environment
Error in file "/nix/store/mbybp46f7swpm015yhw9696i2j5x68jd-system-path/share/applications/org.kde.kfontview.desktop": "font/otf" is an invalid MIME type ("font" is an unregistered media type)
Error in file "/nix/store/mbybp46f7swpm015yhw9696i2j5x68jd-system-path/share/applications/org.kde.kfontview.desktop": "font/ttf" is an invalid MIME type ("font" is an unregistered media type)
building '/nix/store/wyhzdpsg96nqan3qik6phmjx3jvsnzss-dbus-1.drv'...
building '/nix/store/mhqmaj9i5gyjz2kb47h3m9s0sms7r8w3-unit-polkit.service.drv'...
building '/nix/store/8whnafmf02diz71fay1fhq6s7rvr7gfq-unit-systemd-fsck-.service.drv'...
building '/nix/store/f0ynibw8qygwfjl0b837xh3kbpav0k0i-unit-dbus.service.drv'...
building '/nix/store/ry46syy8g0hp06j3sd2cbm6apr21z4ly-unit-dbus.service.drv'...
building '/nix/store/n4qyp0sbsap6jad9hk6kyl5y7hki3g17-user-units.drv'...
building '/nix/store/p006jghrfi2xh76pfhng389p87rk2r91-system-units.drv'...
building '/nix/store/7n80z3sfa9cxvqhlxw9v6v2jwb6z2hkk-etc.drv'...
building '/nix/store/smgqc1a3gp6h9w5gv9g4w7ih3z0vzd7x-nixos-system-nixos-18.09.2108.8008d0bbc69.drv'...
error: creating symlink from '/etc/nixos/result.tmp-3316-1727452871' to '/nix/store/895d0vwd0zmh00sp2gn5lxha8khyzj64-nixos-system-nixos-18.09.2108.8008d0bbc69': Permission denied
```

### Steps to reproduce

enable `allowUnfree = true;` in main configuration.nix
include `vscode` in packages to install

## Environment details

```
[nix-shell:/etc/nixos]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.97, NixOS, 18.09.2108.8008d0bbc69 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2108.8008d0bbc69"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55790
