From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.6-reportlab-3.2.0 fails to compile due to missing art_lgpl_2 lib
Date: Sat, 11 Nov 2017 03:16:40 +0000
Message-ID: <31513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31513
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing reportlab in python 3.6 while compiling from source results in linking errors due to a missing library: gnome2.libart_lgpl

```
At top level:
/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-parset1.c:710:1: warning: _print_value_deep_ defined but not used [-Wunused-function]
 print_value_deep (Gt1PSContext *psc, Gt1Value *val, int nest)
 ^~~~~~~~~~~~~~~~
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DRENDERPM_FT -DLIBART_COMPILATION -DLIBART_VERSION="2.3.20" -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM -I/usr/include/libart-2.0/libart_lgpl -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1 -I/usr/include -I/usr/include/freetype2 -I/share/nix/store/1f94nq25lz9v67dwfifrb2ml3ya19995-python3-3.6.2/include/python3.6m -c /dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-dict.c -o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-dict.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DRENDERPM_FT -DLIBART_COMPILATION -DLIBART_VERSION="2.3.20" -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM -I/usr/include/libart-2.0/libart_lgpl -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1 -I/usr/include -I/usr/include/freetype2 -I/share/nix/store/1f94nq25lz9v67dwfifrb2ml3ya19995-python3-3.6.2/include/python3.6m -c /dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-namecontext.c -o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-namecontext.o
gcc -Wno-unused-result -Wsign-compare -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fPIC -DRENDERPM_FT -DLIBART_COMPILATION -DLIBART_VERSION="2.3.20" -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM -I/usr/include/libart-2.0/libart_lgpl -I/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1 -I/usr/include -I/usr/include/freetype2 -I/share/nix/store/1f94nq25lz9v67dwfifrb2ml3ya19995-python3-3.6.2/include/python3.6m -c /dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-region.c -o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-region.o
gcc -pthread -shared -L/share/nix/store/ndrv7lbvgs9nx3sys4zalzx1mn76x3c1-zlib-1.2.11/lib -L/share/nix/store/4v5hnxz78dx3fpqf30azp0ibl4qbagid-bzip2-1.0.6.0.1/lib -L/share/nix/store/nl95ccnyspzwr98sblj1sxy031h3byw2-expat-2.2.4/lib -L/share/nix/store/cn8c91bi69pva068c7lq1gql7ljlnj8c-xz-5.2.3/lib -L/share/nix/store/c1pc65vp0ncm81wywpwm4xdr7qi52p8w-libffi-3.2.1/lib -L/share/nix/store/1nxzcqrzcvi8w2qi7r82rwpjq994inxf-gdbm-1.13/lib -L/share/nix/store/q4rnmgpvhaxi2szplghpfvyz3n0rkph0-sqlite-3.20.0/lib -L/share/nix/store/7ggdj0c8ywjhqfrjjp3jszkb7xjmsmgb-readline-6.3p08/lib -L/share/nix/store/24p3jz1rhdfniwqr260xf1h0qbw86ivy-ncurses-6.0-20170729/lib -L/share/nix/store/25yw7h2mqqf6a9knlsxyx09504mvwyw5-openssl-1.0.2l/lib -L/share/nix/store/ndrv7lbvgs9nx3sys4zalzx1mn76x3c1-zlib-1.2.11/lib -L/share/nix/store/4v5hnxz78dx3fpqf30azp0ibl4qbagid-bzip2-1.0.6.0.1/lib -L/share/nix/store/nl95ccnyspzwr98sblj1sxy031h3byw2-expat-2.2.4/lib -L/share/nix/store/cn8c91bi69pva068c7lq1gql7ljlnj8c-xz-5.2.3/lib -L/share/nix/store/c1pc65vp0ncm81wywpwm4xdr7qi52p8w-libffi-3.2.1/lib -L/share/nix/store/1nxzcqrzcvi8w2qi7r82rwpjq994inxf-gdbm-1.13/lib -L/share/nix/store/q4rnmgpvhaxi2szplghpfvyz3n0rkph0-sqlite-3.20.0/lib -L/share/nix/store/7ggdj0c8ywjhqfrjjp3jszkb7xjmsmgb-readline-6.3p08/lib -L/share/nix/store/24p3jz1rhdfniwqr260xf1h0qbw86ivy-ncurses-6.0-20170729/lib -L/share/nix/store/25yw7h2mqqf6a9knlsxyx09504mvwyw5-openssl-1.0.2l/lib build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/_renderPM.o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-parset1.o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-dict.o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-namecontext.o build/temp.linux-x86_64-3.6/dev/shm/nix-build-python3.6-reportlab-3.2.0.drv-0/reportlab-3.2.0/src/rl_addons/renderPM/gt1/gt1-region.o -L/usr/local/lib -L/usr/lib -L/share/nix/store/1f94nq25lz9v67dwfifrb2ml3ya19995-python3-3.6.2/lib -L/share/nix/store/1f94nq25lz9v67dwfifrb2ml3ya19995-python3-3.6.2/lib -lfreetype -lart_lgpl_2 -lpython3.6m -o build/lib.linux-x86_64-3.6/reportlab/graphics/_renderPM.cpython-36m-x86_64-linux-gnu.so
/share/nix/store/rrn0lv9s69h7g5vfqi604ws9gsgmmc0q-binutils-2.28.1/bin/ld: cannot find -lart_lgpl_2
collect2: error: ld returned 1 exit status
error: command 'gcc' failed with exit status 1
builder for _/share/nix/store/qi1isq6gykpanxjbinig835irq3sx7nj-python3.6-reportlab-3.2.0.drv_ failed with exit code 1
```

### Steps to reproduce

* nix-build -A python36Packages.reportlab

## Technical details

* System: CentOS release 6.5 (Final)
* Nix version: nix-env (Nix) 1.11.14
* Nixpkgs version: 18.03pre-git
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31513
