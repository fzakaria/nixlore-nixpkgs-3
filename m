From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: atari++ (ataripp) missing libX11 even though it's a build input
Date: Thu, 08 Feb 2018 05:38:04 +0000
Message-ID: <34725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34725
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Running the atari++ that is built from nixpkgs master on NixOS gives:

```
ryantm@laptop2 ~/p/nixpkgs (master)$ result/bin/atari++
result/bin/atari++: error while loading shared libraries: libX11.so.6: cannot open shared object file: No such file or directory
```

### Steps to reproduce

- `nix-build -A ataripp`
- `result/bin/atari++`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.2, NixOS, 18.03.git.2e4aded (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `""`
 - channels(ryantm): `""`
 - nixpkgs: `/home/ryantm/p/nixpkgs`

`ldd` says that libX11 is both found and not found.

```
ryantm@laptop2 ~/p/nixpkgs (master)$ ldd result/bin/atari++ 
        linux-vdso.so.1 (0x00007ffc3b2d4000)
        libSM.so.6 => /nix/store/9svh7dfqn3s9ajm3k63grl76cwhpbqa1-libSM-1.2.2/lib/libSM.so.6 (0x00007fb08346c000)
        libICE.so.6 => /nix/store/xyqw0mf0gak89gikbbn3dnyfp78hq1kh-libICE-1.0.9/lib/libICE.so.6 (0x00007fb08324f000)
        libSDL-1.2.so.0 => /nix/store/vwhb49igmj2kdqm7g5cjlkq99dj7d559-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007fb082fbb000)
        libasound.so.2 => /nix/store/4pkssqmbv6w40c0l4qpk8dy008b5k98x-alsa-lib-1.1.5/lib/libasound.so.2 (0x00007fb082cac000)
        libstdc++.so.6 => /nix/store/kzqrxkxs6lcbhxlalcim7zz6xay0i2f2-gcc-6.4.0-lib/lib/libstdc++.so.6 (0x00007fb08292e000)
        libm.so.6 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libm.so.6 (0x00007fb0825e2000)
        libgcc_s.so.1 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libgcc_s.so.1 (0x00007fb0823cc000)
        libc.so.6 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libc.so.6 (0x00007fb08201a000)
        libX11.so.6 => not found
        libXext.so.6 => not found
        libuuid.so.1 => /nix/store/ihraldx91inqfazri8lbyzkw0v92w66p-util-linux-2.31.1/lib/libuuid.so.1 (0x00007fb081e12000)
        libpulse-simple.so.0 => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib/libpulse-simple.so.0 (0x00007fb081c0d000)
        libpulse.so.0 => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib/libpulse.so.0 (0x00007fb0819bb000)
        libpulsecommon-11.0.so => /nix/store/mkcv47viwcy654wgdckja0mkxxvpjs9g-libpulseaudio-11.0/lib/pulseaudio/libpulsecommon-11.0.so (0x00007fb08173a000)
        libsndfile.so.1 => /nix/store/wpvg4d8y08f4qb1n12hw54w1z4r7ks18-libsndfile-1.0.28/lib/libsndfile.so.1 (0x00007fb0814c1000)
        libFLAC.so.8 => /nix/store/5i19m1n8yamzxspksfwcphb62d9vg74p-flac-1.3.2/lib/libFLAC.so.8 (0x00007fb081268000)
        libvorbisenc.so.2 => /nix/store/5mkcwqmgnx39f3xpjggiyf4mada6h6bw-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007fb080fbf000)
        libvorbis.so.0 => /nix/store/5mkcwqmgnx39f3xpjggiyf4mada6h6bw-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007fb080d93000)
        libogg.so.0 => /nix/store/hilmxlwmj7vwaapc16fm14i4963mw4xa-libogg-1.3.3/lib/libogg.so.0 (0x00007fb080b8c000)
        libdbus-1.so.3 => /nix/store/k2z6vbl9pd950x0gg6xil0z8rzfxi8w5-dbus-1.10.24-lib/lib/libdbus-1.so.3 (0x00007fb08093c000)
        libsystemd.so.0 => /nix/store/w3qn67lga4zkaav7p6z1nk6yfjvj2nwx-systemd-234-lib/lib/libsystemd.so.0 (0x00007fb083806000)
        libcap.so.2 => /nix/store/xrga4z3a9ydfdlk6a3fxbj03x89n7p02-libcap-2.25-lib/lib/libcap.so.2 (0x00007fb080737000)
        librt.so.1 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/librt.so.1 (0x00007fb08052f000)
        libdl.so.2 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libdl.so.2 (0x00007fb08032b000)
        libX11.so.6 => /nix/store/pir9gyi4s5ly7n0sr6n1vwgmjvz5z8zv-libX11-1.6.5/lib/libX11.so.6 (0x00007fb07ffeb000)
        libXext.so.6 => /nix/store/2py2kqlvdrz64bl2mnm1mccpgq06mzzi-libXext-1.3.3/lib/libXext.so.6 (0x00007fb07fdd9000)
        libXrandr.so.2 => /nix/store/8lxp89vdz7wcg5d8f8bw8mjv0bdl14xc-libXrandr-1.5.1/lib/libXrandr.so.2 (0x00007fb07fbce000)
        libXrender.so.1 => /nix/store/vl7mazzyzizrmq7y7pf5dbm9mmhwvj5h-libXrender-0.9.10/lib/libXrender.so.1 (0x00007fb07f9c3000)
        libpthread.so.0 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libpthread.so.0 (0x00007fb07f7a5000)
        /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/ld-linux-x86-64.so.2 => /nix/store/z0b60y0khix9jb74ka56gw7b7n9s8awx-glibc-2.26-131/lib64/ld-linux-x86-64.so.2 (0x00007fb083675000)
        libresolv.so.2 => /nix/store/4h0allsz28x9mdirzb4wv51algacxzr7-glibc-2.26-131/lib/libresolv.so.2 (0x00007fb07f58f000)
        liblzma.so.5 => /nix/store/p8q89pf7xxy5n6j39sjsxryzy38yv2gd-xz-5.2.3/lib/liblzma.so.5 (0x00007fb07f369000)
        liblz4.so.1 => /nix/store/90lz4sav33g326cld2a4ymlygynkkck4-lz4-131/lib/liblz4.so.1 (0x00007fb07f157000)
        libgcrypt.so.20 => /nix/store/r84gj7ljmbza8zjkpqxgyv76g3c13mw4-libgcrypt-1.8.2/lib/libgcrypt.so.20 (0x00007fb07ee3a000)
        libgpg-error.so.0 => /nix/store/0jcjpyyr6rj0v29hw0q1j86lg5794i2j-libgpg-error-1.27/lib/libgpg-error.so.0 (0x00007fb07ec25000)
        libxcb.so.1 => /nix/store/dzw9qqmihc8mn5dxhvqx7qmlgsa4ziga-libxcb-1.12/lib/libxcb.so.1 (0x00007fb07e9fc000)
        libXau.so.6 => /nix/store/k880rmp47ypfcgn181m4syhrwl5bmlik-libXau-1.0.8/lib/libXau.so.6 (0x00007fb07e7f8000)
        libXdmcp.so.6 => /nix/store/x7asd5mldrxvsxsx6skzw9bxfihq870z-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fb07e5f2000)
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34725
