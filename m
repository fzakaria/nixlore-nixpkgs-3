From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build wkhtmltopdf since upgraded to 16.03 channel
Date: Sun, 03 Apr 2016 11:18:28 +0000
Message-ID: <14422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14422
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Hi!
- I tried to upgrade NixOS to the `16.03` channel
- I got an error while building `wkhtmltopdf`
- I removed `wkhtmltopdf` from my package list to finish the upgrade
- I finished the upgrade and rebooted
- I still can't build `wkhtmltopdf` and get the following error:

```
building path(s) ‘/nix/store/fyg8qkyflj5wsidzbkwz34kijhfdw58k-wkhtmltopdf-0.12.2.4’
unpacking sources
unpacking source archive /nix/store/jk6nqx2jyv3f16bg38kmpwqcg0svr787-wkhtmltopdf
source root is wkhtmltopdf
patching sources
applying patch /nix/store/2b3ar6qspk9y65ml2df5bjzypyb970nj-makefix.patch
patching file src/image/image.pro
patching file src/pdf/pdf.pro
configuring
building
make flags: SHELL=/nix/store/w6rc026a5kw9zyvvapqq6li157ckvwq7-bash-4.3-p42/bin/bash
cd src/lib/ && /nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/bin/qmake /tmp/nix-build-wkhtmltopdf-0.12.2.4.drv-0/wkhtmltopdf/src/lib/lib.pro INSTALLBASE=/nix/store/fyg8qkyflj5wsidzbkwz34kijhfdw58k-wkhtmltopdf-0.12.2.4 -o Makefile
cd src/lib/ && make -f Makefile
make[1]: Entering directory '/tmp/nix-build-wkhtmltopdf-0.12.2.4.drv-0/wkhtmltopdf/src/lib'
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT4_STATICPLUGIN_TEXTCODECS -DVERSION=0.12.2.4 -DFULL_VERSION=0.12.2.4 -DBUILDING_DLL -DQT_NODLL -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SVG_LIB -DQT_XMLPATTERNS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/share/qt-4.8.7/mkspecs/linux-g++ -I. -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtCore -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtNetwork -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtGui -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtXmlPatterns -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtSvg -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtWebKit -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include -I../../include -I. -o loadsettings.o ../lib/loadsettings.cc
g++ -c -pipe -O2 -Wall -W -D_REENTRANT -fPIC -DQT4_STATICPLUGIN_TEXTCODECS -DVERSION=0.12.2.4 -DFULL_VERSION=0.12.2.4 -DBUILDING_DLL -DQT_NODLL -DQT_NO_DEBUG -DQT_WEBKIT_LIB -DQT_SVG_LIB -DQT_XMLPATTERNS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/share/qt-4.8.7/mkspecs/linux-g++ -I. -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtCore -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtNetwork -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtGui -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtXmlPatterns -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtSvg -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include/QtWebKit -I/nix/store/rr5gf9daz1vfx7z7xsbz0az8685w475a-qt-mod-4.8.6/include -I../../include -I. -o multipageloader.o ../lib/multipageloader.cc
In file included from ../lib/multipageloader_p.hh:24:0,
                 from ../lib/multipageloader.cc:22:
../lib/multipageloader.hh:30:20: fatal error: QWebPage: No such file or directory
compilation terminated.
Makefile:385: recipe for target 'multipageloader.o' failed
make[1]: *** [multipageloader.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-wkhtmltopdf-0.12.2.4.drv-0/wkhtmltopdf/src/lib'
Makefile:41: recipe for target 'sub-src-lib-make_default-ordered' failed
make: *** [sub-src-lib-make_default-ordered] Error 2
builder for ‘/nix/store/8yhw5sa5nyj0i09kdyyqypxb8v89w65v-wkhtmltopdf-0.12.2.4.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/fnfgc47cpw0p6zrqmsci5wsy7axg124l-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wslr5dy1v0afrks2r0l6h9gpxsmnvz4w-nixos-system-nixos-hosting-16.03.498.f8a5d1e.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wslr5dy1v0afrks2r0l6h9gpxsmnvz4w-nixos-system-nixos-hosting-16.03.498.f8a5d1e.drv’ failed
```

I believe the maintainer of the `wkhtmltopdf` package is @jb55 ; do you have any idea I could try to solve this?
### Steps to reproduce

I believe you just need to build `wkhtmltopdf` from the `16.03` channel.
## Technical details
- System: NixOS `16.03.498.f8a5d1e (Emu)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `16.03.498.f8a5d1e`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14422
