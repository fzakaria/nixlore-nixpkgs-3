From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gssdp fails to build
Date: Mon, 13 Jan 2020 21:31:39 +0000
Message-ID: <77646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77646
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gssdp fails to build

**To Reproduce**
Steps to reproduce the behavior:
1. Try to rebuild gssdp

**Expected behavior**
It should work

Logs: 

```
these derivations will be built:
  /nix/store/pcx6i9ahprs5r11fsl9mw263idhwkvlp-gssdp-1.2.1.drv
building '/nix/store/pcx6i9ahprs5r11fsl9mw263idhwkvlp-gssdp-1.2.1.drv'...
unpacking sources
unpacking source archive /nix/store/9mjng2v9xp4dirwb6vsk42pibv0l3nfj-gssdp-1.2.1.tar.xz
source root is gssdp-1.2.1
setting SOURCE_DATE_EPOCH to timestamp 1556744369 of file gssdp-1.2.1/vala/meson.build
patching sources
configuring
meson flags: --buildtype=plain         --libdir=/nix/store/9jkhs6fg9r761yr8bmzl0rjp35fc4hqm-gssdp-1.2.1/lib --libexecdir=/nix/store/9jkhs6fg9r761yr8bmzl0rjp35fc4hqm-gssdp-1.2.1/libexec         --bindir=/nix/store/ls8hainnj9jvjbhhc80v7ci8lxnki4di-gssdp-1.2.1-bin/bin --sbindir=/nix/store/ls8hainnj9jvjbhhc80v7ci8lxnki4di-gssdp-1.2.1-bin/sbin         --includedir=/nix/store/jml8zzpk77bylf0rbjfmhvccwg79n81c-gssdp-1.2.1-dev/include         --mandir=/nix/store/ls8hainnj9jvjbhhc80v7ci8lxnki4di-gssdp-1.2.1-bin/share/man --infodir=/nix/store/ls8hainnj9jvjbhhc80v7ci8lxnki4di-gssdp-1.2.1-bin/share/info         --localedir=/nix/store/9jkhs6fg9r761yr8bmzl0rjp35fc4hqm-gssdp-1.2.1/share/locale         -Dauto_features=enabled         -Dwrap_mode=nodownload         --prefix=/nix/store/9jkhs6fg9r761yr8bmzl0rjp35fc4hqm-gssdp-1.2.1 -Dgtk_doc=true 
The Meson build system
Version: 0.52.1
Source dir: /build/gssdp-1.2.1
Build dir: /build/gssdp-1.2.1/build
Build type: native build
Project name: gssdp
Project version: 1.2.1
C compiler for the host machine: /nix/store/brcjfi16ms03jwif465jwb33jkhphvhm-gcc-wrapper-9.2.0/bin/cc (gcc 9.2.0 "gcc (GCC) 9.2.0")
C linker for the host machine: GNU ld.bfd 2.31.1
Host machine cpu family: x86
Host machine cpu: i686
Checking if "struct in_pktinfo is available" compiles: YES 
Checking for function "if_nametoindex" : YES 
Checking if "SIOCGIFINDEX is available" compiles: YES 
Configuring config.h using configuration
Checking if "android libc" compiles: NO 
Found pkg-config: /nix/store/cwiw3yl5b3sw8jv2a4iyig9z0hr93jw2-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency glib-2.0 found: YES 2.62.4
Run-time dependency gobject-2.0 found: YES 2.62.4
Run-time dependency gio-2.0 found: YES 2.62.4
Run-time dependency libsoup-2.4 found: YES 2.68.3
Found pkg-config: /nix/store/cwiw3yl5b3sw8jv2a4iyig9z0hr93jw2-pkg-config-0.29.2/bin/pkg-config (0.29.2)
Run-time dependency gtk+-3.0 found: YES 3.24.12
Configuring version.xml using configuration
Build targets in project: 15
Found ninja-1.9.0 at /nix/store/mb1xsj9l3wzh7k8q8ffsd73qvpmn2pr7-ninja-1.9.0/bin/ninja
meson: enabled parallel building
building
build flags: -j8 -l8
[25/32] Linking target tools/gssdp-device-sniffer.dp-1.2@sha/libgssdp-1.2.so.0.0.0.symbols'.KDP.DeviceSniffer.c.o'.
FAILED: tools/gssdp-device-sniffer 
/nix/store/brcjfi16ms03jwif465jwb33jkhphvhm-gcc-wrapper-9.2.0/bin/cc  -o tools/gssdp-device-sniffer 'tools/f9d35d4@@gssdp-device-sniffer@exe/meson-generated_.._org.gupnp.GSSDP.DeviceSniffer.c.o' 'tools/f9d35d4@@gssdp-device-sniffer@exe/gssdp-device-sniffer.c.o' -Wl,--as-needed -Wl,--no-undefined -Wl,-export-dynamic -Wl,--start-group libgssdp/libgssdp-1.2.so.0.0.0 /nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib/libglib-2.0.so /nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib/libgobject-2.0.so /nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib/libgio-2.0.so /nix/store/3r14kfalj5glcv6rdkg99yjgdx17gn6b-libsoup-2.68.3/lib/libsoup-2.4.so /nix/store/ppsd3cbribhn9hi6y7ix2szgjbfg8jwy-gtk+3-3.24.12/lib/libgtk-3.so /nix/store/ppsd3cbribhn9hi6y7ix2szgjbfg8jwy-gtk+3-3.24.12/lib/libgdk-3.so /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpangocairo-1.0.so /nix/store/8n103q18ip21zjl0xh36618291h6bkag-pango-1.44.7/lib/libpango-1.0.so /nix/store/vs7whxvbmfqiixbvfixrv76zw7in024z-harfbuzz-2.6.4/lib/libharfbuzz.so /nix/store/2zid555d7d21gd05nf7jwi1bayav12ln-atk-2.34.1/lib/libatk-1.0.so /nix/store/qh86smdlv5l3zlira588ilvklid59fza-cairo-1.16.0/lib/libcairo-gobject.so /nix/store/qh86smdlv5l3zlira588ilvklid59fza-cairo-1.16.0/lib/libcairo.so /nix/store/p2c4w7q4ghgm006b7ypzy46vagwsz54g-gdk-pixbuf-2.40.0/lib/libgdk_pixbuf-2.0.so -Wl,--end-group '-Wl,-rpath,$ORIGIN/../libgssdp:/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib' -Wl,-rpath-link,/build/gssdp-1.2.1/build/libgssdp -Wl,-rpath-link,/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib
/nix/store/5ddk9mnvsvfb6gmjcvj3afgh5sy1jgz2-binutils-2.31.1/bin/ld: /nix/store/ppsd3cbribhn9hi6y7ix2szgjbfg8jwy-gtk+3-3.24.12/lib/libgtk-3.so: error adding symbols: file in wrong format
collect2: error: ld returned 1 exit status
[30/32] Generating GSSDP-1.2.gir with a custom command.
g-ir-scanner: link: gcc -o /build/gssdp-1.2.1/build/tmp-introspect4n2yfj8c/GSSDP-1.2 /build/gssdp-1.2.1/build/tmp-introspect4n2yfj8c/GSSDP-1.2.o -L. -Wl,-rpath,. -Wl,--no-as-needed -L/build/gssdp-1.2.1/build/libgssdp -Wl,-rpath,/build/gssdp-1.2.1/build/libgssdp -L/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib -Wl,-rpath,/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib -L/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib -Wl,-rpath,/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib -L/nix/store/3r14kfalj5glcv6rdkg99yjgdx17gn6b-libsoup-2.68.3/lib -Wl,-rpath,/nix/store/3r14kfalj5glcv6rdkg99yjgdx17gn6b-libsoup-2.68.3/lib -lgssdp-1.2 -lglib-2.0 -lgobject-2.0 -lgio-2.0 -lsoup-2.4 -L/nix/store/20ilaavhp5p2bzh21vgjf0m5if98gcf9-glib-2.62.4/lib -lgio-2.0 -lgobject-2.0 -Wl,--export-dynamic -lgmodule-2.0 -pthread -lglib-2.0
/nix/store/bqq65gb4i79inx7b3a1jh503j5z19wcf-gcc-9.2.0/lib/gcc/i686-unknown-linux-gnu/9.2.0/include/stddef.h:424: syntax error, unexpected identifier in '  __float128 __max_align_f128 __attribute__((__aligned__(__alignof(__float128))));' at '__float128'
ninja: build stopped: subcommand failed.
builder for '/nix/store/pcx6i9ahprs5r11fsl9mw263idhwkvlp-gssdp-1.2.1.drv' failed with exit code 1
error: build of '/nix/store/pcx6i9ahprs5r11fsl9mw263idhwkvlp-gssdp-1.2.1.drv' failed
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-72-generic, Ubuntu, 18.04.3 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(maciej): `"nixpkgs-20.03pre207249.7e8454fb856"`
 - nixpkgs: `/home/maciej/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77646
