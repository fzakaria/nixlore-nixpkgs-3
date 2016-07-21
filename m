From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error building qtquick derivation
Date: Thu, 21 Jul 2016 17:32:50 +0000
Message-ID: <17154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17154
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've got the following error on dropbox upgrade:

```
make[1]: Entering directory '/tmp/nix-build-qtquick1-5.5.1.drv-0/qtquick1-opensource-src-5.5.1/src'
cd declarative/ && ( test -e Makefile || /nix/store/16vk51d5f2lg9jng1s8p8ixxklb1s3vk-qtquick1-5.5.1/bin/qmake /tmp/nix-build-qtquick1-5.5.1.drv-0/qtquick1-opensource-src-5.5.1/src/declarative/declarative.pro PREFIX=/nix/store/16vk51d5f2lg9jng1s8p8ixxklb1s3vk-qtquick1-5.5.1 -o Makefile ) && make -f Makefile 
Project ERROR: Unknown module(s) in QT: script-private
make[1]: *** [Makefile:45: sub-declarative-make_first-ordered] Error 3
make[1]: Leaving directory '/tmp/nix-build-qtquick1-5.5.1.drv-0/qtquick1-opensource-src-5.5.1/src'
make: *** [Makefile:46: sub-src-make_first] Error 2
builder for ‘/nix/store/31mm3i94cnfk850sqv0pb4bhz71b84py-qtquick1-5.5.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/0g298l3ni1wiw5c3780zwxi9b8d413s1-dropbox-4.4.29.drv’: 1 dependencies couldn't be built
```
## Technical details
- System:16.09pre85931.125ffff (Flounder)
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre86979.d458029

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17154
