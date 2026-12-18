From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ALVR ffmpeg_6
Date: Fri, 18 Dec 2026 10:55:39 +0000
Message-ID: <604151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604151
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

Try to build alvr, which will build ffmpeg_6 pinned to 6.0.0 which will fail.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
CC      libavcodec/libspeexdec.o
CC      libavcodec/libspeexenc.o
CC      libavcodec/libsvtav1.o
libavcodec/libopenjpegenc.c: In function 'mj2_create_image':
libavcodec/libopenjpegenc.c:256:9: warning: 'bpp' is deprecated: Use prec instead [-Wdeprecated-declarations]
  256 |         cmptparm[i].bpp  = desc->comp[i].depth;
      |         ^~~~~~~~
In file included from libavcodec/libopenjpegenc.c:34:
/nix/store/vm4q0srl70n74x0ln8n2v1799l3j0p5y-openjpeg-2.5.4-dev/include/openjpeg-2.5/openjpeg.h:754:45: note: declared here
  754 |     OPJ_DEPRECATED_STRUCT_MEMBER(OPJ_UINT32 bpp, "Use prec instead");
      |                                             ^~~
/nix/store/vm4q0srl70n74x0ln8n2v1799l3j0p5y-openjpeg-2.5.4-dev/include/openjpeg-2.5/openjpeg.h:80:83: note: in definition of macro 'OPJ_DEPRECATED_STRUCT_MEMBER'
   80 | #define OPJ_DEPRECATED_STRUCT_MEMBER(memb, msg) __attribute__ ((deprecated(msg))) memb
      |                                                                                   ^~~~
CC      libavcodec/libtheoraenc.o
CC      libavcodec/libvorbisdec.o
CC      libavcodec/libvorbisenc.o
CC      libavcodec/libvpx.o
CC      libavcodec/libvpxdec.o
CC      libavcodec/libvpxenc.o
CC      libavcodec/libwebpenc.o
libavcodec/libsvtav1.c: In function 'config_enc_params':
libavcodec/libsvtav1.c:196:14: error: 'EbSvtAv1EncConfiguration' has no member named 'enable_adaptive_quantization'
  196 |         param->enable_adaptive_quantization = 0;
      |              ^~
libavcodec/libsvtav1.c: In function 'eb_enc_init':
libavcodec/libsvtav1.c:365:61: warning: passing argument 2 of 'svt_av1_enc_init_handle' from incompatible pointer type [-Wincompatible-pointer-types]
  365 |     svt_ret = svt_av1_enc_init_handle(&svt_enc->svt_handle, svt_enc, &svt_enc->enc_params);
      |                                                             ^~~~~~~
      |                                                             |
      |                                                             SvtContext *
In file included from libavcodec/libsvtav1.c:25:
/nix/store/y4xgkcahzgvh2pi4yygmr4k249kczz7h-svt-av1-4.1.0/include/svt-av1/EbSvtAv1Enc.h:1039:31: note: expected 'EbSvtAv1EncConfiguration *' but argument is of type 'SvtContext *'
 1039 |     EbSvtAv1EncConfiguration* config_ptr); // config_ptr will be loaded with default params from the library
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
libavcodec/libsvtav1.c:365:15: error: too many arguments to function 'svt_av1_enc_init_handle'; expected 2, have 3
  365 |     svt_ret = svt_av1_enc_init_handle(&svt_enc->svt_handle, svt_enc, &svt_enc->enc_params);
      |               ^~~~~~~~~~~~~~~~~~~~~~~                                ~~~~~~~~~~~~~~~~~~~~
/nix/store/y4xgkcahzgvh2pi4yygmr4k249kczz7h-svt-av1-4.1.0/include/svt-av1/EbSvtAv1Enc.h:1037:20: note: declared here
 1037 | EB_API EbErrorType svt_av1_enc_init_handle(
      |                    ^~~~~~~~~~~~~~~~~~~~~~~
make: *** [ffbuild/common.mak:81: libavcodec/libsvtav1.o] Error 1
make: *** Waiting for unfinished jobs....
error: Cannot build '/nix/store/ib4wq8ii8aw7ck2102zb0a0wbb06kj6b-ffmpeg-6.0.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/37rwsyycskpls0ysix1cdq6y2am60nam-ffmpeg-6.0-bin
         /nix/store/5n12b8n6la9b8ndfmcd7v1n928890nfy-ffmpeg-6.0-lib
         /nix/store/lv2j6c6djx80qnhkj5zvr3ag9aw6wd5f-ffmpeg-6.0-dev
         /nix/store/m4fzvwhjjcw0g75xyr0smsyl8q539jl8-ffmpeg-6.0-data
         /nix/store/zn2vs7hpcnds5vq6mq9cki44aqlliari-ffmpeg-6.0
       Last 25 log lines:
       > CC    libavcodec/libvpxdec.o
       > CC       libavcodec/libvpxenc.o
       > CC       libavcodec/libwebpenc.o
       > libavcodec/libsvtav1.c: In function 'config_enc_params':
       > libavcodec/libsvtav1.c:196:14: error: 'EbSvtAv1EncConfiguration' has no member named 'enable_adaptive_quantization'
       >   196 |         param->enable_adaptive_quantization = 0;
       >       |              ^~
       > libavcodec/libsvtav1.c: In function 'eb_enc_init':
       > libavcodec/libsvtav1.c:365:61: warning: passing argument 2 of 'svt_av1_enc_init_handle' from incompatible pointer type [-Wincompatible-pointer-types]
       >   365 |     svt_ret = svt_av1_enc_init_handle(&svt_enc->svt_handle, svt_enc, &svt_enc->enc_params);
       >       |                                                             ^~~~~~~
       >       |                                                             |
       >       |                                                             SvtContext *
       > In file included from libavcodec/libsvtav1.c:25:
       > /nix/store/y4xgkcahzgvh2pi4yygmr4k249kczz7h-svt-av1-4.1.0/include/svt-av1/EbSvtAv1Enc.h:1039:31: note: expected 'EbSvtAv1EncConfiguration *' but argument is of type 'SvtContext *'
       >  1039 |     EbSvtAv1EncConfiguration* config_ptr); // config_ptr will be loaded with default params from the library
       >       |     ~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~
       > libavcodec/libsvtav1.c:365:15: error: too many arguments to function 'svt_av1_enc_init_handle'; expected 2, have 3
       >   365 |     svt_ret = svt_av1_enc_init_handle(&svt_enc->svt_handle, svt_enc, &svt_enc->enc_params);
       >       |               ^~~~~~~~~~~~~~~~~~~~~~~                                ~~~~~~~~~~~~~~~~~~~~
       > /nix/store/y4xgkcahzgvh2pi4yygmr4k249kczz7h-svt-av1-4.1.0/include/svt-av1/EbSvtAv1Enc.h:1037:20: note: declared here
       >  1037 | EB_API EbErrorType svt_av1_enc_init_handle(
       >       |                    ^~~~~~~~~~~~~~~~~~~~~~~
       > make: *** [ffbuild/common.mak:81: libavcodec/libsvtav1.o] Error 1
       > make: *** Waiting for unfinished jobs....
       For full logs, run:
         nix-store -l /nix/store/ib4wq8ii8aw7ck2102zb0a0wbb06kj6b-ffmpeg-6.0.drv
```

### Additional context

Fix already provided in #604148 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.67, NixOS, 27.05 (Axolotl), 27.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.4
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/eyjhb/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/eyjhb/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/eyjhb/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/eyjhb/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/v3ysdlrmyhfzn09km4j2fqk15mvz1dcz-lix-2.95.4/share`
 - channels(root): `"nixos"`
 - channels(eyjhb): `"nixos"`
 - nixpkgs: `/nix/store/i3qyis8xvvp5fnbml3sg8gvqfvk1ck03-iz7wqz4vgwwsd00qn55s5gimjzim9sfl-pkgs-unstable-patched`


### Notify maintainers

@eyJhb 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604151
