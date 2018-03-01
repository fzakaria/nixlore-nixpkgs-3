From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv fails to build
Date: Thu, 01 Mar 2018 19:42:35 +0000
Message-ID: <36186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36186
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using nixos unstable small
```
g++ -Wno-deprecated -I../.. -DARCH_X86_64 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC -pthread -std=c++11 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2
-pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -I/nix/store/fv873hbhz1sx88chnz9v3gdzfm0rdjzg-movit-1.5.1-dev/include/movit -I/nix/store/3qdlxhkda14pdv1m1wcpj6inmrbrvkpz-eigen-3.2.10/include/eigen3 -I/nix/store/jj9vjdl8bsa17bfigkmnc4b856qgw7wq-epoxy-1.3.1-dev/include -DSHADERDIR=\"/nix/store/68k80f4086k8d95nkmczv5fgdbik72jd-movit-1.5.1/share/movit\"   -c -o transition_movit_mix.o transition_movit_mix.cpp
g++ -Wno-deprecated -I../.. -DARCH_X86_64 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC -pthread -std=c++11 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2
-pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -I/nix/store/fv873hbhz1sx88chnz9v3gdzfm0rdjzg-movit-1.5.1-dev/include/movit -I/nix/store/3qdlxhkda14pdv1m1wcpj6inmrbrvkpz-eigen-3.2.10/include/eigen3 -I/nix/store/jj9vjdl8bsa17bfigkmnc4b856qgw7wq-epoxy-1.3.1-dev/include -DSHADERDIR=\"/nix/store/68k80f4086k8d95nkmczv5fgdbik72jd-movit-1.5.1/share/movit\"   -c -o transition_movit_overlay.o transition_movit_overlay.cpp
g++ -shared -o ../libmltopengl.so factory.o consumer_xgl.o filter_glsl_manager.o filter_movit_blur.o filter_movit_convert.o filter_movit_crop.o filter_movit_deconvolution_sharpen.o filter_movit_diffusion.o filter_movit_glow.o filter_movit_lift_gamma_gain.o filter_movit_mirror.o filter_movit_opacity.o filter_movit_rect.o filter_movit_resample.o filter_movit_resize.o filter_movit_saturation.o filter_movit_vignette.o filter_movit_white_balance.o mlt_movit_input.o transition_movit_luma.o transition_movit_mix.o transition_movit_overlay.o -L../../framework -lmlt -lm -Wl,--no-undefined -Wl,--as-needed -L../../mlt++ -lmlt++ -L/nix/store/la9hdacahx2n4j1bqm8d5gnbcgvambrk-epoxy-1.3.1/lib -lmovit -lepoxy -lpthread -lGL -lX11
make[2]: Leaving directory '/tmp/nix-build-mlt-6.4.1.drv-0/mlt-6.4.1/src/modules/opengl'
make[2]: Entering directory '/tmp/nix-build-mlt-6.4.1.drv-0/mlt-6.4.1/src/modules/opencv'
gcc -I../.. -DARCH_X86_64 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC -pthread -I/nix/store/icmgwrwgka10nm8qlmf8sj1q1jfmsxzx-opencv-3.4.0/include/opencv -I/nix/store/icmgwrwgka10nm8qlmf8sj1q1jfmsxzx-opencv-3.4.0/include   -c -o factory.o factory.c
g++ -std=c++11 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -Wno-deprecated -I../.. -DARCH_X86_64 -Wall -DPIC   -O2 -pipe -fno-tree-dominator-opts -fno-tree-pre -ffast-math -DUSE_MMX -DUSE_SSE -DUSE_SSE2 -g -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -fPIC -pthread -I/nix/store/icmgwrwgka10nm8qlmf8sj1q1jfmsxzx-opencv-3.4.0/include/opencv -I/nix/store/icmgwrwgka10nm8qlmf8sj1q1jfmsxzx-opencv-3.4.0/include   -c -o filter_opencv_tracker.o filter_opencv_tracker.cpp
filter_opencv_tracker.cpp: In function 'void analyze(mlt_filter, cv::Mat, private_data*, int, int, int, int)':
filter_opencv_tracker.cpp:114:33: error: 'create' is not a member of 'cv::Tracker'
    data->tracker = cv::Tracker::create( "KCF" );
                                 ^~~~~~
filter_opencv_tracker.cpp:118:33: error: 'create' is not a member of 'cv::Tracker'
    data->tracker = cv::Tracker::create( data->algo );
                                 ^~~~~~
make[2]: *** [<builtin>: filter_opencv_tracker.o] Error 1
make[2]: Leaving directory '/tmp/nix-build-mlt-6.4.1.drv-0/mlt-6.4.1/src/modules/opencv'
make[1]: *** [Makefile:5: all] Error 1
make[1]: Leaving directory '/tmp/nix-build-mlt-6.4.1.drv-0/mlt-6.4.1/src/modules'
make: *** [Makefile:9: all] Error 1
builder for ‘/nix/store/kp6bx8w24wdn5nl2p3y2f2pw0x8hdyj1-mlt-6.4.1.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/widhjz1nqfyymcpm9p03fkwdzl14f1zh-kdenlive-17.12.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aygss978i4blfhfksbzwn3v47841s0ik-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/avabfbra0qb7hg72646597ihx1znvqa2-nixos-system-subi-18.03pre130151.268d99b1fe4.drv’: 1 dependencies couldn't be built
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.5, NixOS, 18.03pre129183.a3c96fd4de3 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(hyper): `"nixos-18.03pre123638.1258d9a4914"`
 - channels(root): `"nixos-18.03pre130151.268d99b1fe4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36186
