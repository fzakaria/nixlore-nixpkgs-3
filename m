From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x42-plugins doesn't build on unstable
Date: Fri, 13 Jul 2018 13:00:07 +0000
Message-ID: <43482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43482
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package ``x42-plugins`` doesn't build on NixOS unstable.

## Technical details

I get the following error:
```
building '/nix/store/rjrf4lkmxca9b5pfgyrr2nnhmz251vlv-x42-plugins-20180320.drv'...
unpacking sources
patching sources
patching script interpreter paths in ./stepseq.lv2/gridgen.sh
./stepseq.lv2/gridgen.sh: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash PREFIX=\$\(out\) FONTFILE=/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts/truetype/FreeSansBold.ttf
test -d .git -a .gitmodules -a -f Makefile.git && make -f Makefile.git submodule_check
make: [Makefile:25: submodule_check] Error 1 (ignored)
make -C balance.lv2
make[1]: Entering directory '/build/x42-plugins-20180320/balance.lv2'
Version: 0.6.6 -> 0 6 6
LV2 Version: 1548 0
sed "s/@LV2NAME@/balance/;s/@LIB_EXT@/.so/" \
  manifest.ttl.in > build/manifest.ttl
sed "s/@LV2NAME@/balance/;s/@LV2GUI@/balanceUI/;s/@LIB_EXT@/.so/;s/@UI_TYPE@/X11UI/" \
        manifest.ui.ttl.in >> build/manifest.ttl
sed "s/@VERSION@/lv2:microVersion 0 ;lv2:minorVersion 1548 ;/g" \
        balance.ttl.in > build/balance.ttl
sed "s/@UI_TYPE@/X11UI/;s/@UI_REQ@/lv2:requiredFeature ui:idleInterface; lv2:extensionData ui:idleInterface;/;" \
        balance.ui.ttl.in >> build/balance.ttl
g++  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC `pkg-config --cflags lv2` -DHAVE_LV2_1_8 \
  -o build/balance.so balance.c \
  -shared -Wl,-Bstatic -Wl,-Bdynamic  -lm
strip -s build/balance.so
g++  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC `pkg-config --cflags lv2` -DHAVE_LV2_1_8 `pkg-config --cflags glu gl` -DFONTFILE=\"/nix/store/y1hybm8h1kln0hg06c42m4g1wsblc0ig-freefont-ttf-20120503/share/fonts/truetype/FreeSansBold.ttf\" `pkg-config --cflags freetype2` `pkg-config --cflags ftgl` -DHAVE_FTGL -DUINQHACK=Blc -DFONTSIZE=36 \
        -o build/balanceUI.so ui.c \
        -shared -Wl,-Bstatic -Wl,-Bdynamic  pugl/pugl_x11.c -lX11 `pkg-config --libs glu ftgl` `pkg-config --libs ftgl`
strip -s build/balanceUI.so
make[1]: Leaving directory '/build/x42-plugins-20180320/balance.lv2'
make -C convoLV2
make[1]: Entering directory '/build/x42-plugins-20180320/convoLV2'
sed "s/@LV2NAME@/convoLV2/;s/@LV2GUI@/convoLV2UI/;s/@LIB_EXT@/.so/" \
  lv2ttl/manifest.ttl.in > build/manifest.ttl
sed "s/@CLV2UI@//" \
        lv2ttl/convoLV2.ttl.in > build/convoLV2.ttl
g++  -msse -msse2 -mfpmath=sse -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -Wall -fPIC `pkg-config --cflags glib-2.0 lv2 sndfile samplerate` -DHAVE_LV2_1_8 \
  -o build/convoLV2.so lv2.c convolution.cc \
   \
  -shared -Wl,-Bstatic -Wl,-Bdynamic  -lzita-convolver `pkg-config --libs sndfile samplerate` -lm
convolution.cc:51:3: error: #error "This programs requires zita-convolver 3.x.x"
 # error "This programs requires zita-convolver 3.x.x"
   ^~~~~
convolution.cc: In function 'int clv_initialize(LV2convolv*, unsigned int, unsigned int, unsigned int, unsigned int)':
convolution.cc:347:17: error: 'class Convproc' has no member named 'set_density'
  clv->convproc->set_density (clv->density);
                 ^~~~~~~~~~~
convolution.cc:382:5: error: no matching function for call to 'Convproc::configure(const unsigned int&, const unsigned int&, unsigned int&, const unsigned int&, const unsigned int&, const unsigned int&)'
     )) {
     ^
In file included from convolution.cc:45:0:
/nix/store/v26bcy25jxh3g70wjcaryz7642ydrn64-zita-convolver-4.0.0/include/zita-convolver.h:387:9: note: candidate: int Convproc::configure(uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, uint32_t, float)
     int configure (uint32_t  ninp,
         ^~~~~~~~~
/nix/store/v26bcy25jxh3g70wjcaryz7642ydrn64-zita-convolver-4.0.0/include/zita-convolver.h:387:9: note:   candidate expects 7 arguments, 6 provided
make[1]: *** [Makefile:128: build/convoLV2.so] Error 1
make[1]: Leaving directory '/build/x42-plugins-20180320/convoLV2'
make: *** [Makefile:17: convoLV2] Error 2
builder for '/nix/store/rjrf4lkmxca9b5pfgyrr2nnhmz251vlv-x42-plugins-20180320.drv' failed with exit code 2


```


 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.5, NixOS, 18.09pre145679.dae9cf6106d (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(bart): `""`
 - channels(root): `"nixos-18.09pre145679.dae9cf6106d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43482
