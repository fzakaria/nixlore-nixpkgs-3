From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 13:58:06 +0000
Message-ID: <9840.c139879038@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139879038
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't look like the `patchelf` works here:

```
sven@linux-etoq:~/projects/nixpkgs/test> ldd ~/libgl-shim/libGL.so.1 | sort
    /lib64/ld-linux-x86-64.so.2 (0x00007f5ab9700000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f5ab8998000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007f5ab8368000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f5ab90b8000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f5ab8d08000)
    libdl.so.2 => /lib64/libdl.so.2 (0x00007f5ab8570000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f5ab92d0000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007f5ab8778000)
    linux-vdso.so.1 (0x00007fff907d8000)
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd result/lib/redeclipse/redeclipse | sort
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007fb11f570000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007fb11bde0000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007fb11e4e0000)
    libSDL-1.2.so.0 => /nix/store/9sy7rrin9rd4j83mjwmgwc179s81miqg-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007fb11ef98000)
    libSDL_image-1.2.so.0 => /nix/store/rzd2mf38xlwscky57mj5pbpgqk05viyh-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0 (0x00007fb11eb58000)
    libSDL_mixer-1.2.so.0 => /nix/store/j7i02c53qcwbdlzj9rhc8314j2b2ah5h-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0 (0x00007fb11e908000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007fb11f230000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007fb11d2e0000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fb11d0d8000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007fb11b080000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007fb11ae70000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007fb11ac60000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007fb11cba8000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007fb119c00000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007fb11d708000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007fb11b298000)
    libdbus-1.so.3 => /nix/store/s42mk8l35nh0p3li6qq9gmpmq37dh7qf-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007fb11b4a0000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007fb11ced0000)
    libfluidsynth.so.1 => /nix/store/sjx30jsbj84slvc6lp9riary46llqmfl-fluidsynth-1.1.6/lib/libfluidsynth.so.1 (0x00007fb11a278000)
    libgcc_s.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libgcc_s.so.1 (0x00007fb11daa8000)
    libglib-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libglib-2.0.so.0 (0x00007fb119238000)
    libgthread-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libgthread-2.0.so.0 (0x00007fb119570000)
    libjack.so.0 => /nix/store/rhrj3y0nvxk0699jnrlfx30sh92nnxfc-libjack2-2015-06-02/lib/libjack.so.0 (0x00007fb119778000)
    libjpeg.so.62 => /nix/store/pfgx11m6kr910i2xrs3679faz3v67plf-libjpeg-turbo-1.4.1/lib/libjpeg.so.62 (0x00007fb11a7c0000)
    libjson-c.so.2 => /nix/store/jaklgzhv2qcq9h71w95sw0c49dbrqc7r-json-c-0.12/lib/libjson-c.so.2 (0x00007fb11c2c0000)
    liblzma.so.5 => /nix/store/ivp3pna40wrq4i2whp4ijksfi4b8z58k-xz-5.2.1/lib/liblzma.so.5 (0x00007fb1199d8000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007fb11dcc0000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007fb11b6e8000)
    libopus.so.0 => /nix/store/984qsrday6gg7fv7m9r7dg8dv7x2fsxs-libopus-1.1/lib/libopus.so.0 (0x00007fb118fe8000)
    libpng16.so.16 => /nix/store/kxrznj68yq3ph6m2wc1vbxh4qw6ql2f2-libpng-apng-1.6.18/lib/libpng16.so.16 (0x00007fb11aa28000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007fb11ed78000)
    libpulse-simple.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007fb11c9a0000)
    libpulse.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007fb11c750000)
    libpulsecommon-6.0.so => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007fb11c4d0000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007fb11e2d8000)
    libsmpeg-0.4.so.0 => /nix/store/1rf3z0498vinjw4jjk4rx6fvnq55ahgm-smpeg-svn390/lib/libsmpeg-0.4.so.0 (0x00007fb119e08000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007fb11c058000)
    libstdc++.so.6 => /nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/libstdc++.so.6 (0x00007fb11dfc8000)
    libtiff.so.5 => /nix/store/pgs7icihncbf27n1jvlb30zbxwf7q5zc-libtiff-4.0.4beta/lib/libtiff.so.5 (0x00007fb11a548000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007fb11b8f0000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007fb11bb28000)
    libvorbisfile.so.3 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisfile.so.3 (0x00007fb11a068000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007fb11d4e8000)
    libz.so.1 => /nix/store/alsvwzkiw4b7ip38l4nlfjijdvg3fvzn-zlib-1.2.8/lib/libz.so.1 (0x00007fb11e6f0000)
    linux-vdso.so.1 (0x00007ffc9a588000)
sven@linux-etoq:~/projects/nixpkgs/test> patchelf --set-rpath /lib:/usr/lib:/lib64:/usr/lib64 ~/libgl-shim/libGL.so.1 
sven@linux-etoq:~/projects/nixpkgs/test> ldd ~/libgl-shim/libGL.so.1 | sort
    /lib64/ld-linux-x86-64.so.2 (0x00007f008db90000)
    libX11.so.6 => /usr/lib64/libX11.so.6 (0x00007f008ce28000)
    libXau.so.6 => /usr/lib64/libXau.so.6 (0x00007f008c7f8000)
    libXext.so.6 => /usr/lib64/libXext.so.6 (0x00007f008d548000)
    libc.so.6 => /lib64/libc.so.6 (0x00007f008d198000)
    libdl.so.2 => /lib64/libdl.so.2 (0x00007f008ca00000)
    libpthread.so.0 => /lib64/libpthread.so.0 (0x00007f008d760000)
    libxcb.so.1 => /usr/lib64/libxcb.so.1 (0x00007f008cc08000)
    linux-vdso.so.1 (0x00007ffc83de8000)
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd result/lib/redeclipse/redeclipse | sort
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007faea4388000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007faea0bf8000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007faea32f8000)
    libSDL-1.2.so.0 => /nix/store/9sy7rrin9rd4j83mjwmgwc179s81miqg-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007faea3db0000)
    libSDL_image-1.2.so.0 => /nix/store/rzd2mf38xlwscky57mj5pbpgqk05viyh-SDL_image-1.2.12/lib/libSDL_image-1.2.so.0 (0x00007faea3970000)
    libSDL_mixer-1.2.so.0 => /nix/store/j7i02c53qcwbdlzj9rhc8314j2b2ah5h-SDL_mixer-1.2.12/lib/libSDL_mixer-1.2.so.0 (0x00007faea3720000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007faea4048000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007faea20f8000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007faea1ef0000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007fae9fe98000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007fae9fc88000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007fae9fa78000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007faea19c0000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007fae9ea18000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007faea2520000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007faea00b0000)
    libdbus-1.so.3 => /nix/store/s42mk8l35nh0p3li6qq9gmpmq37dh7qf-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007faea02b8000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007faea1ce8000)
    libfluidsynth.so.1 => /nix/store/sjx30jsbj84slvc6lp9riary46llqmfl-fluidsynth-1.1.6/lib/libfluidsynth.so.1 (0x00007fae9f090000)
    libgcc_s.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libgcc_s.so.1 (0x00007faea28c0000)
    libglib-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libglib-2.0.so.0 (0x00007fae9e050000)
    libgthread-2.0.so.0 => /nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib/libgthread-2.0.so.0 (0x00007fae9e388000)
    libjack.so.0 => /nix/store/rhrj3y0nvxk0699jnrlfx30sh92nnxfc-libjack2-2015-06-02/lib/libjack.so.0 (0x00007fae9e590000)
    libjpeg.so.62 => /nix/store/pfgx11m6kr910i2xrs3679faz3v67plf-libjpeg-turbo-1.4.1/lib/libjpeg.so.62 (0x00007fae9f5d8000)
    libjson-c.so.2 => /nix/store/jaklgzhv2qcq9h71w95sw0c49dbrqc7r-json-c-0.12/lib/libjson-c.so.2 (0x00007faea10d8000)
    liblzma.so.5 => /nix/store/ivp3pna40wrq4i2whp4ijksfi4b8z58k-xz-5.2.1/lib/liblzma.so.5 (0x00007fae9e7f0000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007faea2ad8000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007faea0500000)
    libopus.so.0 => /nix/store/984qsrday6gg7fv7m9r7dg8dv7x2fsxs-libopus-1.1/lib/libopus.so.0 (0x00007fae9de00000)
    libpng16.so.16 => /nix/store/kxrznj68yq3ph6m2wc1vbxh4qw6ql2f2-libpng-apng-1.6.18/lib/libpng16.so.16 (0x00007fae9f840000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007faea3b90000)
    libpulse-simple.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007faea17b8000)
    libpulse.so.0 => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007faea1568000)
    libpulsecommon-6.0.so => /nix/store/6v1gd5apxh6kda9xpak54n75j3s9jrm9-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007faea12e8000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007faea30f0000)
    libsmpeg-0.4.so.0 => /nix/store/1rf3z0498vinjw4jjk4rx6fvnq55ahgm-smpeg-svn390/lib/libsmpeg-0.4.so.0 (0x00007fae9ec20000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007faea0e70000)
    libstdc++.so.6 => /nix/store/kpzihgr24vi2rrxcdfv3grnfcaw7jvf4-gcc-4.9.3/lib/libstdc++.so.6 (0x00007faea2de0000)
    libtiff.so.5 => /nix/store/pgs7icihncbf27n1jvlb30zbxwf7q5zc-libtiff-4.0.4beta/lib/libtiff.so.5 (0x00007fae9f360000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007faea0708000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007faea0940000)
    libvorbisfile.so.3 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisfile.so.3 (0x00007fae9ee80000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007faea2300000)
    libz.so.1 => /nix/store/alsvwzkiw4b7ip38l4nlfjijdvg3fvzn-zlib-1.2.8/lib/libz.so.1 (0x00007faea3508000)
    linux-vdso.so.1 (0x00007fffca900000)
```

It doesn't look much better for OpenArena, when adding the wrapper script variables:

```
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ LD_LIBRARY_PATH=/nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib:/nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib:/nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/bin/ldd openarena/result/openarena-0.8.8/openarena.x86_64 | sort
    /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/ld-linux-x86-64.so.2 (0x00007fc1e6350000)
    libFLAC.so.8 => /nix/store/qqirmdsi35rz753jj33f9h61c3rzwi0n-flac-1.3.1/lib/libFLAC.so.8 (0x00007fc1e3cb0000)
    libGL.so.1 => /home/sven/libgl-shim/libGL.so.1 (0x00007fc1e5ea8000)
    libSDL-1.2.so.0 => /nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib/libSDL-1.2.so.0 (0x00007fc1e60b8000)
    libX11.so.6 => /nix/store/9ml7lw7ajnk7jxc1mvrbywqldn0yb98s-libX11-1.6.3/lib/libX11.so.6 (0x00007fc1e3268000)
    libXau.so.6 => /nix/store/nk2gxi8kq0qanw43ssiirw7kza8qb0ia-libXau-1.0.8/lib/libXau.so.6 (0x00007fc1e23e0000)
    libXdmcp.so.6 => /nix/store/fspwri6dyw5r658wr0dxxxmpf0q96vy1-libXdmcp-1.1.2/lib/libXdmcp.so.6 (0x00007fc1e21d8000)
    libXext.so.6 => /nix/store/75m6jc60b3p6ppviwbp37sf6xkvwhx72-libXext-1.3.3/lib/libXext.so.6 (0x00007fc1e3050000)
    libXrandr.so.2 => /nix/store/1w8ms3a1lmmvrdszx3zi1056wav0jmff-libXrandr-1.5.0/lib/libXrandr.so.2 (0x00007fc1e2e40000)
    libXrender.so.1 => /nix/store/hl26m6jg9hdr31lv73g7vg78174sy3wx-libXrender-0.9.9/lib/libXrender.so.1 (0x00007fc1e2c30000)
    libasound.so.2 => /nix/store/vjszhl1hh62qlk6rqzqdidjfpxd519n5-alsa-lib-1.0.29/lib/libasound.so.2 (0x00007fc1e4a78000)
    libattr.so.1 => /nix/store/1a5pkc2sm5jd71hxxi9hj9211cc79mck-attr-2.4.47/lib/libattr.so.1 (0x00007fc1e2808000)
    libc.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libc.so.6 (0x00007fc1e4da0000)
    libcap.so.2 => /nix/store/1yq6l4hdfrki9vxrxrciqfaf4z0cflvw-libcap-2.24/lib/libcap.so.2 (0x00007fc1e35a8000)
    libdbus-1.so.3 => /nix/store/byb21384hrw1fsh9rzzrvkq3bmm0dlv8-dbus-libs-1.8.20/lib/libdbus-1.so.3 (0x00007fc1e37b0000)
    libdl.so.2 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libdl.so.2 (0x00007fc1e5448000)
    libjson-c.so.2 => /nix/store/2jmm5hdpmfirdl80jyiakvjlilp6gldv-json-c-0.12/lib/libjson-c.so.2 (0x00007fc1e4190000)
    libm.so.6 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libm.so.6 (0x00007fc1e5140000)
    libogg.so.0 => /nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib/libogg.so.0 (0x00007fc1e5858000)
    libpthread.so.0 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/libpthread.so.0 (0x00007fc1e2a10000)
    libpulse-simple.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse-simple.so.0 (0x00007fc1e4870000)
    libpulse.so.0 => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/libpulse.so.0 (0x00007fc1e4620000)
    libpulsecommon-6.0.so => /nix/store/qklab0a6cs5bhvf0iv88szg5pwbjypbg-libpulseaudio-6.0/lib/pulseaudio/libpulsecommon-6.0.so (0x00007fc1e43a0000)
    librt.so.1 => /nix/store/qlxp7vb63fp8kx5vk9a0y3rj8svbvl27-glibc-2.21/lib/librt.so.1 (0x00007fc1e5650000)
    libsndfile.so.1 => /nix/store/gn43gi6d25idldfw3wyvhigf7ah7i65w-libsndfile-1.0.25/lib/libsndfile.so.1 (0x00007fc1e3f28000)
    libvorbis.so.0 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbis.so.0 (0x00007fc1e5a60000)
    libvorbisenc.so.2 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisenc.so.2 (0x00007fc1e39f8000)
    libvorbisfile.so.3 => /nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib/libvorbisfile.so.3 (0x00007fc1e5c98000)
    libxcb.so.1 => /nix/store/pzc1cmnbn0ch6ilgi64clxvlx2v23q4p-libxcb-1.11/lib/libxcb.so.1 (0x00007fc1e25e8000)
    linux-vdso.so.1 (0x00007ffde6bf0000)
```

One thing I realized for OpenArena, taking into account its wrapper script (displaying the LD_LIBRARY_PATH):

```
sven@linux-etoq:~/projects/nixpkgs/test> LD_LIBRARY_PATH=~/libgl-shim/ LD_LIBRARY_PATH=/nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib:/nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib:/nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH ~/show-path.sh       
/nix/store/y9mdjaxnlyqca3c27iri7nvnn7xlk1yh-SDL-1.2.15/lib:/nix/store/f55clf16r2lkq5c18pnfarbf13d9z62p-libogg-1.3.2/lib:/nix/store/g77q8cq3y21nkf9f6ndj0gvjr4x4mk9a-libvorbis-1.3.5/lib:/home/sven/libgl-shim/
```

I'm not sure whether that's right.
