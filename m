From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Steam failing to build on unstable
Date: Fri, 29 Sep 2017 17:44:14 +0000
Message-ID: <29934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29934
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Steam fails to build due to missing download.

### Steps to reproduce
```
no
  0     0    0     0    0     0      0      0 --:--:--  0:00:13 --:--:--     0yes
checking for canonicalize_file_name...   CC       statcmd.o
yes
checking for dup3...   CCLD     dpkg-statoverride
yes
checking for getrlimit... yes
  CC       trigcmd.o
  0     0    0     0    0     0      0      0 --:--:--  0:00:14 --:--:--     0  CCLD     dpkg-trigger
yes
checking for getsysinfo... no
checking for gettimeofday... (cached) yes
checking for on_exit... make[2]: Leaving directory '/tmp/nix-build-dpkg-1.18.24.drv-0/dpkg-1.18.24/src'
Making all in utils
make[2]: Entering directory '/tmp/nix-build-dpkg-1.18.24.drv-0/dpkg-1.18.24/utils'
  CC       update_alternatives-update-alternatives.o
yes
checking for psignal... yes
  0     0    0     0    0     0      0      0 --:--:--  0:00:15 --:--:--     0
curl: (22) The requested URL returned error: 504 Gateway Time-out
error: cannot download SteamFonts.zip from any mirror
builder for ‘/nix/store/8ww7mp6sw6898f7n7jhqnj9zihaq1krc-SteamFonts.zip.drv’ failed with exit code 1
building path(s) ‘/nix/store/34zd6l4a228kk5hsggr9zy1a7f94ncs1-gtk2-engines-murrine.deb’
cannot build derivation ‘/nix/store/r3bakp86r7cpsg7dp3kaqvd05p3gp78v-steam-fonts-1.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/xgklizh4vdbpp38jy3ac2ffnfcyjcjq2-gtk2-engines-murrine.deb’
cannot build derivation ‘/nix/store/r0wn72djlsmik3npw2vz5zn4j0a3hzlk-steam-usr-target.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/rh3r33apc5ggnl0dlf0z5zazhkmydbs6-steam_1.0.0.51.tar.gz’
building path(s) ‘/nix/store/qlfkzfphw0qk725kmbpfzs8vl83bv95l-teamspeak.desktop’
building path(s) ‘/nix/store/2ikqy1bd7vy5z7kcxmp6424ik9013wyn-httpd.conf’
cannot build derivation ‘/nix/store/d0pzzbspnf8fmklnxy854gi35rgjy17s-steam-fhs.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/dl2wh49nspbcqq9dncv197p139mafwgk-steam-init.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/rip84vlja2b1093dlv33n5cy03rcx0az-initrd-fsinfo’
cannot build derivation ‘/nix/store/q32qg4d9hy4yhilz8i6i93vdi7j4gsl0-steam.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/ylc4fphpxlrcrfcbkp4rhwbrlg3jf2fb-teamviewer_12.0.76279_i386.deb’
building path(s) ‘/nix/store/af4dmbda7zva7a32nkjk3qdsx6zwzkw7-torrc’
building path(s) ‘/nix/store/ybihpi2x18d74cykxycj04aadbzrrq5a-keymap’
cannot build derivation ‘/nix/store/bjrkpk3mlqppv9pyf8dndmfrb87r6gi2-system-path.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/ga7z8a75919fb8fhbm8b1sz6ayjrx6jd-torsocks.conf’
building path(s) ‘/nix/store/p6rwqhyjri1pc1kjxmdn36bxln6ip0p9-udev-rules’
building path(s) ‘/nix/store/ks1rm4ijjd8j2q0svsgwyr430pqkw1z4-unit-alsa-store.service’
cannot build derivation ‘/nix/store/wjas8k9pq1vhllfh1zm7k35kxmjhy37d-nixos-system-subi-18.03pre116572.9824ca6975.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/wjas8k9pq1vhllfh1zm7k35kxmjhy37d-nixos-system-subi-18.03pre116572.9824ca6975.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

`18.03pre116347.272c0bf88c (Impala)`

* Nix version: (run `nix-env --version`)

`nix-env (Nix) 1.11.15`

* Nixpkgs version: (run `nix-instantiate --eval "<nixpkgs>" -A lib.nixpkgsVersion`)

`"18.03pre116572.9824ca6975"`

* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

`build-use-sandbox = false`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29934
