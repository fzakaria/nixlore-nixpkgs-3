From: "mitchty" <mitchty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: fix load
Date: Tue, 31 May 2016 17:21:31 +0000
Message-ID: <15726.c222758133@nixpkgs.nixlore.dev>
In-Reply-To: <15726@nixpkgs.nixlore.dev>
References: <15726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15726#issuecomment-222758133
X-GitHub-Login: mitchty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this breaks building libgd on darwin:

```
/nix/store/vcyafvgczvncb0rz19xd2npvmwvw5svj-bash-4.3-p42/bin/bash ../libtool  --tag=CC   --mode=link clang  -Werror -g -O2 -I/usr/X11/include -fvisibility=hidden -version-info 3:20201:0 -no-undefined -L/usr/X11/lib -o libgd.la -rpath /nix/store/xdp0qk09lii58jykdh1j1dp83hgawzd3-gd-2.2.1/lib gd.lo gd_bmp.lo gd_color.lo gd_color_map.lo gd_color_match.lo gd_crop.lo gd_filename.lo gd_filter.lo gd_gd.lo gd_gd2.lo gd_gif_in.lo gd_gif_out.lo gd_interpolation.lo gd_io.lo gd_io_dp.lo gd_io_file.lo gd_io_ss.lo gd_jpeg.lo gd_matrix.lo gd_nnquant.lo gd_png.lo gd_rotate.lo gd_security.lo gd_ss.lo gd_tga.lo gd_tiff.lo gd_topal.lo gd_transform.lo gd_version.lo gd_wbmp.lo gd_webp.lo gd_xbm.lo gdcache.lo gdfontg.lo gdfontl.lo gdfontmb.lo gdfonts.lo gdfontt.lo gdft.lo gdfx.lo gdhelpers.lo gdkanji.lo gdtables.lo gdxpm.lo wbmp.lo  -L/nix/store/a0p5z9nvb4cnjqr7j91k53hkff3afbgg-zlib-1.2.8/lib -lz  -L/nix/store/06gas5qhfqgk1h8d8qmbdf3snw0j5qgr-libpng-apng-1.6.21/lib -lpng16  -L/nix/store/s0q37bvl25iqx4wv7jg732jcvijhw2bv-freetype-2.6.2/lib -lfreetype  -L/nix/store/jjxxr9r3j6d5kglcaycrkxahyp0ar0gk-fontconfig-2.11.1-lib/lib -L/nix/store/s0q37bvl25iqx4wv7jg732jcvijhw2bv-freetype-2.6.2/lib -lfontconfig -lfreetype   -ljpeg   -lwebp
libtool: link: clang -dynamiclib  -o .libs/libgd.3.dylib  .libs/gd.o .libs/gd_bmp.o .libs/gd_color.o .libs/gd_color_map.o .libs/gd_color_match.o .libs/gd_crop.o .libs/gd_filename.o .libs/gd_filter.o .libs/gd_gd.o .libs/gd_gd2.o .libs/gd_gif_in.o .libs/gd_gif_out.o .libs/gd_interpolation.o .libs/gd_io.o .libs/gd_io_dp.o .libs/gd_io_file.o .libs/gd_io_ss.o .libs/gd_jpeg.o .libs/gd_matrix.o .libs/gd_nnquant.o .libs/gd_png.o .libs/gd_rotate.o .libs/gd_security.o .libs/gd_ss.o .libs/gd_tga.o .libs/gd_tiff.o .libs/gd_topal.o .libs/gd_transform.o .libs/gd_version.o .libs/gd_wbmp.o .libs/gd_webp.o .libs/gd_xbm.o .libs/gdcache.o .libs/gdfontg.o .libs/gdfontl.o .libs/gdfontmb.o .libs/gdfonts.o .libs/gdfontt.o .libs/gdft.o .libs/gdfx.o .libs/gdhelpers.o .libs/gdkanji.o .libs/gdtables.o .libs/gdxpm.o .libs/wbmp.o   -L/usr/X11/lib -L/nix/store/a0p5z9nvb4cnjqr7j91k53hkff3afbgg-zlib-1.2.8/lib -L/nix/store/06gas5qhfqgk1h8d8qmbdf3snw0j5qgr-libpng-apng-1.6.21/lib /nix/store/06gas5qhfqgk1h8d8qmbdf3snw0j5qgr-libpng-apng-1.6.21/lib/libpng16.dylib -lz -L/nix/store/s0q37bvl25iqx4wv7jg732jcvijhw2bv-freetype-2.6.2/lib -L/nix/store/jjxxr9r3j6d5kglcaycrkxahyp0ar0gk-fontconfig-2.11.1-lib/lib -lfontconfig -lfreetype -ljpeg -lwebp  -g -O2   -install_name  /nix/store/xdp0qk09lii58jykdh1j1dp83hgawzd3-gd-2.2.1/lib/libgd.3.dylib -compatibility_version 4 -current_version 4.20201 -Wl,-single_module
ld: malformed 64-bit a.b.c.d.e version number: 4.20201
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
Makefile:660: recipe for target 'libgd.la' failed
make[2]: *** [libgd.la] Error 1
make[2]: Leaving directory '/private/var/folders/2y/9y9d_x9s5wd6_9822sj3x3zh000c8w/T/nix-build-gd-2.2.1.drv-0/libgd-2.2.1/src'
Makefile:575: recipe for target 'all' failed
make[1]: *** [all] Error 2
make[1]: Leaving directory '/private/var/folders/2y/9y9d_x9s5wd6_9822sj3x3zh000c8w/T/nix-build-gd-2.2.1.drv-0/libgd-2.2.1/src'
Makefile:416: recipe for target 'all-recursive' failed
make: *** [all-recursive] Error 1
builder for ‘/nix/store/ppwg756h5bx21x62cp8m99z113lzka12-gd-2.2.1.drv’ failed with exit code 2
```
