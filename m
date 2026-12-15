From: "BedHedd" <BedHedd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: legcord: venmic build causes screensharing to crash
Date: Tue, 15 Dec 2026 22:12:13 +0000
Message-ID: <602976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602976
X-GitHub-Login: BedHedd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

legcord crashes whenever I screenshare on my wayland, kde pc. It doesn't happen with Vesktop. My pi coding agent + GLM 5.3 found the issue and described it as
<blockquote>
Legcord crashes because nixpkgs' autoPatchelf pass corrupts the prebuilt venmic PipeWire addon — patchelf zeroes venmic's _init code during rpath rewriting, so the dlopen() triggered when the screenshare picker opens faults on wiped bytes.
</blockquote>

### Steps to reproduce

1. join a channel
2. start screenshare
3. select screen from kde screenshare portal
4. legcord crashes and kde returns throws this error in the logs section

### Minimal reproducer
```nix
nix-build -E 'let nixpkgs = builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c555305170f8bdcc9d420912c04cdf3d6d61d08c.tar.gz"; pkgs = import nixpkgs { config = {}; overlays = []; }; in pkgs.legcord'
unpacking 'https://github.com/NixOS/nixpkgs/archive/c555305170f8bdcc9d420912c04cdf3d6d61d08c.tar.gz' into the Git cache...
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
/nix/store/nrfkqzmr3k2xhn549h80zpgkdgs8vrl5-legcord-1.3.1
```
### Expected behaviour

screenshare should start up rather than crash the app

### Screenshots

_No response_

### Relevant log output
```console
PID: 3283041 (electron)
           TID: 3283041 (electron)
           UID: 1000 (bedhedd)
           GID: 100 (users)
        Signal: 11 (SEGV) si_code: SEGV_ACCERR
     Timestamp: Tue 2026-12-15 16:02:30 CST (5s ago)
  Command Line: $'/nix/store/hcg8ri261kjjpdh11jbvdq03ca3jvks0-electron-unwrapped-44.11.5/libexec/electron/electron /nix/store/nrfkqzmr3k2xhn549h80zpgkdgs8vrl5-legcord-1.3.1/share/lib/legcord/resources/app.asar'
    Executable: /nix/store/hcg8ri261kjjpdh11jbvdq03ca3jvks0-electron-unwrapped-44.11.5/libexec/electron/electron
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-legcord-3283041.scope
          Unit: user@1000.service
     User Unit: app-legcord-3283041.scope
         Slice: user-1000.slice
     Owner UID: 1000 (bedhedd)
       Boot ID: ad07ce1b615442a1888bbad5ed452c31
    Machine ID: 550f806d6fa14a63b780035511bf6171
      Hostname: master-of-cooling
       Storage: /var/lib/systemd/coredump/core.electron.1000.ad07ce1b615442a1888bbad5ed452c31.3283041.1797372150000000.zst (present)
  Size on Disk: 31M
       Message: Process 3283041 (electron) of user 1000 dumped core.
                
                Module libnuma.so.1 without build-id.
                Module libopenh264.so.7 without build-id.
                Module libx265.so.216 without build-id.
                Module libGLX.so.0 without build-id.
                Module libGL.so.1 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libspeechd.so.2 without build-id.
                Module libnssckbi.so without build-id.
                Module libfreeblpriv3.so without build-id.
                Module libsoftokn3.so without build-id.
                Module libdconfsettings.so without build-id.
                Module libstdc++.so.6 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libthai.so.0 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libselinux.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxslt.so.1 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libpulse.so.0 without build-id.
                Module libasound.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Stack trace of thread 3283041:
                #0  0x000075914b0302cc _init (venmic-x64.node + 0x2cc)
                #1  0x00007592749e753d _dl_init (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x653d)
                #2  0x00007592749e353f _dl_catch_exception (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x253f)
                #3  0x00007592749eec99 dl_open_worker (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xdc99)
                #4  0x00007592749e3489 _dl_catch_exception (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #5  0x00007592749ef0ea _dl_open (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0xe0ea)
                #6  0x000075927289b6d4 dlopen_doit (libc.so.6 + 0x9b6d4)
                #7  0x00007592749e3489 _dl_catch_exception (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #8  0x00007592749e35e9 _dl_catch_error (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25e9)
                #9  0x000075927289b123 _dlerror_run (libc.so.6 + 0x9b123)
                #10 0x000075927289b79b dlopen@GLIBC_2.2.5 (libc.so.6 + 0x9b79b)
                #11 0x0000611e80fe4961 n/a (electron + 0x3d69961)
                #12 0x0000611e80f7f975 _ZN4node11Environment12TryLoadAddonEPKciRKNSt4__Cr8functionIFbPNS_7binding4DLibEEEE (electron + 0x3d04975)
                #13 0x0000611e80fe0157 _ZN4node7binding6DLOpenERKN2v820FunctionCallbackInfoINS1_5ValueEEE (electron + 0x3d65157)
                #14 0x0000611e80726bd4 n/a (electron + 0x34abbd4)
                #15 0x0000611e80725001 n/a (electron + 0x34aa001)
                #16 0x0000611e80725001 n/a (electron + 0x34aa001)
                #17 0x0000611e80725001 n/a (electron + 0x34aa001)
                #18 0x0000611ee0072098 n/a (n/a + 0x0)
                #19 0x0000611ee006ff30 n/a (n/a + 0x0)
                #20 0x0000611ee0070cb6 n/a (n/a + 0x0)
                #21 0x0000611e80725001 n/a (electron + 0x34aa001)
                #22 0x0000611ee0071812 n/a (n/a + 0x0)
                #23 0x0000611e80725001 n/a (electron + 0x34aa001)
                #24 0x0000611e80725001 n/a (electron + 0x34aa001)
                #25 0x0000611e80725001 n/a (electron + 0x34aa001)
                #26 0x0000611ee00f4488 n/a (n/a + 0x0)
                #27 0x0000611ee017b2a4 n/a (n/a + 0x0)
                #28 0x0000611e80721c1c n/a (electron + 0x34a6c1c)
                #29 0x0000611e8072196b n/a (electron + 0x34a696b)
                #30 0x0000611e831009ae n/a (electron + 0x5e859ae)
                #31 0x0000611e830ff947 n/a (electron + 0x5e84947)
                #32 0x0000611e82fbe476 _ZN2v88Function4CallEPNS_7IsolateENS_5LocalINS_7ContextEEENS3_INS_5ValueEEEiPS7_ (electron + 0x5d43476)
                #33 0x0000611e80eddf84 _ZN4node20InternalMakeCallbackEPNS_11EnvironmentEN2v85LocalINS2_6ObjectEEES5_NS3_INS2_8FunctionEEEiPNS3_INS2_5ValueEEENS_13async_contextES9_ (electron + 0x3c62f84)
                #34 0x0000611e80ede4d7 _ZN4node20InternalMakeCallbackEPN2v87IsolateENS0_5LocalINS0_6ObjectEEENS3_INS0_8FunctionEEEiPNS3_INS0_5ValueEEENS_13async_contextES9_ (electron + 0x3c634d7)
                #35 0x0000611e80df1c94 n/a (electron + 0x3b76c94)
                #36 0x0000611e80cbe513 n/a (electron + 0x3a43513)
                #37 0x0000611e80cbcde2 n/a (electron + 0x3a41de2)
                #38 0x0000611e85e3154e n/a (electron + 0x8bb654e)
                #39 0x0000611e80cbdf4b n/a (electron + 0x3a42f4b)
                #40 0x0000611e868cd2ba n/a (electron + 0x96522ba)
                #41 0x0000611e868d4547 n/a (electron + 0x9659547)
                #42 0x0000611e868cf29c n/a (electron + 0x965429c)
                #43 0x0000611e86eb61f4 n/a (electron + 0x9c3b1f4)
                #44 0x0000611e86eb6735 n/a (electron + 0x9c3b735)
                #45 0x0000611e863bdeeb n/a (electron + 0x9142eeb)
                #46 0x0000611e863dfbbc n/a (electron + 0x9164bbc)
                #47 0x0000611e86458ff7 n/a (electron + 0x91ddff7)
                #48 0x0000611e863e0713 n/a (electron + 0x9165713)
                #49 0x0000611e863a2000 n/a (electron + 0x9127000)
                #50 0x0000611e8470380e n/a (electron + 0x748880e)
                #51 0x0000611e846ff3b8 n/a (electron + 0x74843b8)
                #52 0x0000611e8156204a n/a (electron + 0x42e704a)
                #53 0x0000611e815616b8 n/a (electron + 0x42e66b8)
                #54 0x0000611e8155e017 n/a (electron + 0x42e3017)
                #55 0x0000611e80b626c5 n/a (electron + 0x38e76c5)
                #56 0x000075927282b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #57 0x000075927282b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #58 0x0000611e80656025 _start (electron + 0x33db025)
                
                Stack trace of thread 3283057:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x0000611e8644f338 n/a (electron + 0x91d4338)
                #3  0x0000611e8644f19b n/a (electron + 0x91d419b)
                #4  0x0000611e863e0713 n/a (electron + 0x9165713)
                #5  0x0000611e863a2000 n/a (electron + 0x9127000)
                #6  0x0000611e847064c3 n/a (electron + 0x748b4c3)
                #7  0x0000611e8640a760 n/a (electron + 0x918f760)
                #8  0x0000611e8642121f n/a (electron + 0x91a621f)
                #9  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283059:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bd1b epoll_pwait (libc.so.6 + 0x12bd1b)
                #2  0x0000611e80b5e9b7 uv__io_poll (electron + 0x38e39b7)
                #3  0x0000611e80b49240 uv_run (electron + 0x38ce240)
                #4  0x0000611e810f58cb _ZZN4node23WorkerThreadsTaskRunner20DelayedTaskScheduler5StartEvENUlPvE_8__invokeES2_ (electron + 0x3e7a8cb)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283060:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e810f1f85 n/a (electron + 0x3e76f85)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283056:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                #3  0x0000611e86420963 n/a (electron + 0x91a5963)
                #4  0x0000611e86453dcd n/a (electron + 0x91d8dcd)
                #5  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #6  0x0000611e8640230a n/a (electron + 0x918730a)
                #7  0x0000611e864030fa n/a (electron + 0x91880fa)
                #8  0x0000611e86402efd n/a (electron + 0x9187efd)
                #9  0x0000611e86402deb n/a (electron + 0x9187deb)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283046:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291b885 __poll (libc.so.6 + 0x11b885)
                #2  0x0000611e85062767 n/a (electron + 0x7de7767)
                #3  0x0000611e8642121f n/a (electron + 0x91a621f)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283058:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86376f95 n/a (electron + 0x90fbf95)
                #6  0x0000611e863e0713 n/a (electron + 0x9165713)
                #7  0x0000611e863a2000 n/a (electron + 0x9127000)
                #8  0x0000611e8640a4a8 n/a (electron + 0x918f4a8)
                #9  0x0000611e8640a760 n/a (electron + 0x918f760)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283062:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e810f1f85 n/a (electron + 0x3e76f85)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283054:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x0000611e8644f338 n/a (electron + 0x91d4338)
                #3  0x0000611e8644f19b n/a (electron + 0x91d419b)
                #4  0x0000611e863e0713 n/a (electron + 0x9165713)
                #5  0x0000611e863a2000 n/a (electron + 0x9127000)
                #6  0x0000611e863ef708 n/a (electron + 0x9174708)
                #7  0x0000611e8640a760 n/a (electron + 0x918f760)
                #8  0x0000611e8642121f n/a (electron + 0x91a621f)
                #9  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283052:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927290f45b wait4 (libc.so.6 + 0x10f45b)
                #2  0x0000611e8644207d n/a (electron + 0x91c707d)
                #3  0x0000611e8644418a n/a (electron + 0x91c918a)
                #4  0x0000611e8642121f n/a (electron + 0x91a621f)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283055:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                #3  0x0000611e86420963 n/a (electron + 0x91a5963)
                #4  0x0000611e86453dcd n/a (electron + 0x91d8dcd)
                #5  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #6  0x0000611e8640230a n/a (electron + 0x918730a)
                #7  0x0000611e864030fa n/a (electron + 0x91880fa)
                #8  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #9  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283064:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007592728a8368 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa8368)
                #3  0x0000611e80b59142 uv_sem_wait (electron + 0x38de142)
                #4  0x0000611e81316714 n/a (electron + 0x409b714)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283061:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e810f1f85 n/a (electron + 0x3e76f85)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283082:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e80b428b9 n/a (electron + 0x38c78b9)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283089:
                #0  0x00007592729295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x0000759274906a57 g_cond_wait (libglib-2.0.so.0 + 0x9ea57)
                #2  0x000075927489245c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a45c)
                #3  0x0000759274892981 g_async_queue_pop (libglib-2.0.so.0 + 0x2a981)
                #4  0x00007592726a0bc8 fc_thread_func (libpangoft2-1.0.so.0 + 0xebc8)
                #5  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283080:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e80b428b9 n/a (electron + 0x38c78b9)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283083:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e80b428b9 n/a (electron + 0x38c78b9)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283093:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x00007592748d13b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007592748d1bdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x0000759270cff38d dconf_gdbus_worker_thread (libdconfsettings.so + 0xe38d)
                #5  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283111:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86376f95 n/a (electron + 0x90fbf95)
                #6  0x0000611e863e0713 n/a (electron + 0x9165713)
                #7  0x0000611e863a2000 n/a (electron + 0x9127000)
                #8  0x0000611e8640a4a8 n/a (electron + 0x918f4a8)
                #9  0x0000611e8640a760 n/a (electron + 0x918f760)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283075:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x00007592748d13b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007592748d1bdf g_main_context_iteration (libglib-2.0.so.0 + 0x69bdf)
                #4  0x00007592748d1c31 glib_worker_main (libglib-2.0.so.0 + 0x69c31)
                #5  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283106:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283092:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x00007592748d13b8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x693b8)
                #3  0x00007592748d1e4f g_main_loop_run (libglib-2.0.so.0 + 0x69e4f)
                #4  0x000075927414c4be gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14c4be)
                #5  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283116:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283090:
                #0  0x00007592729295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x0000759274906a57 g_cond_wait (libglib-2.0.so.0 + 0x9ea57)
                #2  0x000075927489245c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a45c)
                #3  0x0000759274907514 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9f514)
                #4  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283130:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x0000611e8644f338 n/a (electron + 0x91d4338)
                #3  0x0000611e8644f19b n/a (electron + 0x91d419b)
                #4  0x0000611e863e0713 n/a (electron + 0x9165713)
                #5  0x0000611e863a2000 n/a (electron + 0x9127000)
                #6  0x0000611e8640a4a8 n/a (electron + 0x918f4a8)
                #7  0x0000611e8640a760 n/a (electron + 0x918f760)
                #8  0x0000611e8642121f n/a (electron + 0x91a621f)
                #9  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283105:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                #3  0x0000611e86420963 n/a (electron + 0x91a5963)
                #4  0x0000611e86453dcd n/a (electron + 0x91d8dcd)
                #5  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #6  0x0000611e8640230a n/a (electron + 0x918730a)
                #7  0x0000611e864030fa n/a (electron + 0x91880fa)
                #8  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #9  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283110:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e87f62cd8 n/a (electron + 0xace7cd8)
                #4  0x0000611e8642121f n/a (electron + 0x91a621f)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283119:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283263:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352576:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283265:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283189:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bd1b epoll_pwait (libc.so.6 + 0x12bd1b)
                #2  0x0000611e80b5e9b7 uv__io_poll (electron + 0x38e39b7)
                #3  0x0000611e80b49240 uv_run (electron + 0x38ce240)
                #4  0x0000611e80edec35 _ZN4node21SpinEventLoopInternalEPNS_11EnvironmentE (electron + 0x3c63c35)
                #5  0x0000611e811c8027 _ZN4node6worker6Worker3RunEv (electron + 0x3f4d027)
                #6  0x0000611e811cf51b n/a (electron + 0x3f5451b)
                #7  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #8  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283427:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283107:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291b885 __poll (libc.so.6 + 0x11b885)
                #2  0x0000611e86427f4b n/a (electron + 0x91acf4b)
                #3  0x0000611e8642121f n/a (electron + 0x91a621f)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283108:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                #3  0x0000611e86420963 n/a (electron + 0x91a5963)
                #4  0x0000611e86453dcd n/a (electron + 0x91d8dcd)
                #5  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #6  0x0000611e8640230a n/a (electron + 0x918730a)
                #7  0x0000611e864030fa n/a (electron + 0x91880fa)
                #8  0x0000611e86402f2d n/a (electron + 0x9187f2d)
                #9  0x0000611e86402df5 n/a (electron + 0x9187df5)
                #10 0x0000611e8642121f n/a (electron + 0x91a621f)
                #11 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352572:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283333:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291c16a read (libc.so.6 + 0x11c16a)
                #2  0x0000759261003a63 get_reply (libspeechd.so.2 + 0x3a63)
                #3  0x0000759261003dc8 spd_events_handler (libspeechd.so.2 + 0x3dc8)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283428:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283264:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283117:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402efd n/a (electron + 0x9187efd)
                #8  0x0000611e86402deb n/a (electron + 0x9187deb)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352573:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352575:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283118:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352577:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283426:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e86453d70 n/a (electron + 0x91d8d70)
                #4  0x0000611e863bacbe n/a (electron + 0x913fcbe)
                #5  0x0000611e86402379 n/a (electron + 0x9187379)
                #6  0x0000611e864030fa n/a (electron + 0x91880fa)
                #7  0x0000611e86402ecd n/a (electron + 0x9187ecd)
                #8  0x0000611e86402dbc n/a (electron + 0x9187dbc)
                #9  0x0000611e8642121f n/a (electron + 0x91a621f)
                #10 0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352495:
                #0  0x00007592729295ed syscall (libc.so.6 + 0x1295ed)
                #1  0x0000759274906f65 g_cond_wait_until (libglib-2.0.so.0 + 0x9ef65)
                #2  0x000075927489241d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a41d)
                #3  0x0000759274892b19 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2ab19)
                #4  0x00007592749079c3 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9f9c3)
                #5  0x000075927490720e g_thread_proxy (libglib-2.0.so.0 + 0x9f20e)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352578:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283081:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x0000611e80b428b9 n/a (electron + 0x38c78b9)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283053:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927292bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x0000611e8644f338 n/a (electron + 0x91d4338)
                #3  0x0000611e8644f09f n/a (electron + 0x91d409f)
                #4  0x0000611e863e0713 n/a (electron + 0x9165713)
                #5  0x0000611e863a2000 n/a (electron + 0x9127000)
                #6  0x0000611e8640a4a8 n/a (electron + 0x918f4a8)
                #7  0x0000611e8640a760 n/a (electron + 0x918f760)
                #8  0x0000611e8642121f n/a (electron + 0x91a621f)
                #9  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283104:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927291c16a read (libc.so.6 + 0x11c16a)
                #2  0x0000611e80e45e5c n/a (electron + 0x3bcae5c)
                #3  0x0000611e8642121f n/a (electron + 0x91a621f)
                #4  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3283112:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007592728a8368 __new_sem_wait_slow64.constprop.0 (libc.so.6 + 0xa8368)
                #3  0x0000611e80b59142 uv_sem_wait (electron + 0x38de142)
                #4  0x0000611e80dfc3a5 n/a (electron + 0x3b813a5)
                #5  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 3352574:
                #0  0x00007592728a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x000075927289bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x000075927289ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007591509a37c9 cnd_wait (libgallium-26.3.1.so + 0x7a37c9)
                #4  0x000075915095699c util_queue_thread_func (libgallium-26.3.1.so + 0x75699c)
                #5  0x00007591509a3708 impl_thrd_routine (libgallium-26.3.1.so + 0x7a3708)
                #6  0x000075927289f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x000075927292ba4c __clone3 (libc.so.6 + 0x12ba4c)
                ELF object binary architecture: AMD x86-64



# legcord cli output
 legcord --version
Legcord has been run before. Skipping setup.
Wayland detected, using PipeWire for video capture.
Config is fine
Window config is fine
[Proxy] Node fetch: no HTTP(S)_PROXY in environment
No performance modes set
WebRTC HW baseline enabled
Linux VAAPI HW encode/decode flags enabled
Registered DBus service at app.legcord.Legcord /app/legcord/Legcord
Connected with freedesktop portal version 2
Registered app.legcord.Legcord in freedesktop Registry.
[Mod Loader]: shelter Cache hit!
Setting up CSP unrestricter...
[Proxy] Applying session proxy: {"mode":"system","proxyBypassRules":"<local>"}
[Mod Loader]: vencord Cache hit!
[3354658:1215/160456.628794:ERROR:ui/ozone/platform/wayland/gpu/wayland_surface_factory.cc:249] '--ozone-platform=wayland' is not compatible with Vulkan. Consider switching to '--ozone-platform=x11' or disabling Vulkan
Venmic Node module should be on path /nix/store/nrfkqzmr3k2xhn549h80zpgkdgs8vrl5-legcord-1.3.1/share/lib/legcord/resources/app.asar/dist/venmic-x64.node
[Detectables] Loaded 0 custom detectables
[arRPC] process started {
  processScanning: true,
  windowsLegacyScanning: false,
  scanInterval: 5000
}
1
[arRPC] worker settings {
  processScanning: true,
  windowsLegacyScanning: false,
  scanInterval: 5000
}
[arRPC > ipc] listening at /run/user/1000/discord-ipc-0
[arRPC > websocket] listening on 6463
[arRPC > process] started
[Theme Manager] Loaded Quick CSS
Setting language to en-US
{
  frame: WebFrameMain {
    _events: [Object: null prototype] {},
    _eventsCount: 0
  },
  securityOrigin: 'https://discord.com/',
  userGesture: true,
  videoRequested: true,
  audioRequested: true
}
WebRTC Capturer detected, using native window picker.
trying to import /nix/store/nrfkqzmr3k2xhn549h80zpgkdgs8vrl5-legcord-1.3.1/share/lib/legcord/resources/app.asar/dist/venmic-x64.node
fish: Job 1, 'legcord --version' terminated by signal SIGSEGV (Address boundary error)
```
### Additional context

my pi coding agent wrote a patch that resolved got screen sharing to work and stop crashing the app, I built it on my system with dendritic nix and got it. If this is a hack, feel free to close this issue as I have no idea what it is doing. I just wanted to post it in case other people had the error
```nix
# Legcord (Discord client), carrying a fix for the nixpkgs venmic crash.
#
# BUG (nixpkgs legcord 1.3.1, still present on master): the package patches
# the prebuilt venmic PipeWire addon (@vencord/venmic, used for screenshare
# audio) with `autoPatchelf` — i.e. patchelf 0.15.2 `--set-rpath`. On this
# particular ELF (its DT_INIT/_init sits in the first page of the R+X segment),
# patchelf's rewrite zeroes the bytes at the _init address: the ELF still
# declares DT_INIT=0x2cc, but the code there is wiped, so dlopen() SIGSEGVs.
# Legcord dlopen()s venmic as soon as the screenshare picker opens on Linux
# (`venmicList` IPC → require(venmic)), so every screenshare attempt kills
# the whole app (SEGV_ACCERR in venmic's _init, see coredumps).
#
# FIX: after the build's patchelf passes run, copy the pristine prebuilt
# addons back from the build tree (node_modules was never patchelf'd) and
# resolve venmic's NEEDED libs (libpipewire, libpulse, libstdc++) via
# LD_LIBRARY_PATH exported from the shell wrapper instead of an ELF RUNPATH.
{ ... }:

{
  config.home.legcord = { pkgs, lib, ... }:
    let
      # Plain file in nativeBuildInputs is sourced as a setup hook by stdenv.
      # It is appended last, so its postFixupHooks entry runs *after*
      # autoPatchelfPostFixup (fixup phase), i.e. after the corruption.
      venmicFixHook = pkgs.writeText "legcord-venmic-fix-hook.sh" ''
        legcordVenmicFixHook() {
          local unpacked="$out/share/lib/legcord/resources/app.asar.unpacked"

          # Restore pristine prebuilt addons: the packed copies under $out
          # were clobbered by `autoPatchelf ./dist` (buildPhase) and the
          # global fixup-phase autoPatchelf; the build-tree copies were not.
          cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-x64/node-napi-v7.node \
             "$unpacked/dist/venmic-x64.node"
          cp ./node_modules/@vencord/venmic/prebuilds/venmic-addon-linux-arm64/node-napi-v7.node \
             "$unpacked/dist/venmic-arm64.node"

          # venmic's NEEDED libs can no longer resolve via a RUNPATH (setting
          # one is what corrupts the binary), so export LD_LIBRARY_PATH from
          # the shell wrapper instead: insert a line before its `exec` line
          # (re-wrapping would clobber `exec -a "$0"` argv0/WM_CLASS).
          local libpath="${lib.makeLibraryPath [
            pkgs.pipewire
            pkgs.libpulseaudio
            pkgs.libgcc
            (lib.getLib pkgs.stdenv.cc.cc)
          ]}"
          sed -i "/^exec /i export LD_LIBRARY_PATH=\"$libpath\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}\"" \
             "$out/bin/legcord"
          grep -q '^export LD_LIBRARY_PATH=' "$out/bin/legcord" || {
            echo "legcord venmic fix: failed to patch $out/bin/legcord wrapper" >&2
            return 1
          }
        }
        postFixupHooks+=(legcordVenmicFixHook)
      '';
    in
    {
      home.packages = [
        (pkgs.legcord.overrideAttrs (old: {
          nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ venmicFixHook ];
        }))
      ];
    };
}

```
### System metadata

 nix-shell -p nix-info --run "nix-info -m"
warning: ignoring the client-specified setting 'auto-optimise-store', because it is a restricted setting and you are not a trusted user
this path will be fetched (16.7 KiB download, 60.0 KiB unpacked):
  /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux
copying path '/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.1, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`

### Notify maintainers

@wrmilling @water-sucks @@nyabinary

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602976
