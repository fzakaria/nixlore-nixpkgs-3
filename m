From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java segfaults when running JOSM
Date: Sun, 01 May 2016 07:10:49 +0000
Message-ID: <15117.c216021621@nixpkgs.nixlore.dev>
In-Reply-To: <15117@nixpkgs.nixlore.dev>
References: <15117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15117#issuecomment-216021621
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the stacktrace, the segfault seems to happen in freetype:
```
#0  0x00007efd380593e8 in raise () from /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libc.so.6
#1  0x00007efd3805a86a in abort () from /nix/store/phffgv3pwihmpdyk8xsz3wv8ydysch8w-glibc-2.23/lib/libc.so.6
#2  0x00007efd36adabb9 in os::abort(bool) ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/server/libjvm.so
#3  0x00007efd36c81a2f in VMError::report_and_die() ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/server/libjvm.so
#4  0x00007efd36ae36ff in JVM_handle_linux_signal ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/server/libjvm.so
#5  0x00007efd36ad80d8 in signalHandler(int, siginfo_t*, void*) ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/server/libjvm.so
#6  <signal handler called>
#7  0x0000000000000000 in ?? ()
#8  0x00007efd37b7a70d in gray_find_cell () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#9  0x00007efd37b7a7ba in gray_record_cell () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#10 0x00007efd37b7a896 in gray_set_cell () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#11 0x00007efd37b7afdc in gray_render_line () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#12 0x00007efd37b7b4b2 in gray_render_conic () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#13 0x00007efd37b7bc94 in gray_conic_to () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#14 0x00007efd37af9ad3 in FT_Outline_Decompose ()
   from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#15 0x00007efd37b7c2e5 in gray_convert_glyph_inner ()
   from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#16 0x00007efd37b7c81b in gray_convert_glyph () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#17 0x00007efd37b7cd1e in gray_raster_render () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#18 0x00007efd37b855f8 in ft_smooth_render_generic ()
   from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#19 0x00007efd37b85e6d in ft_smooth_render () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#20 0x00007efd37af884f in FT_Render_Glyph_Internal ()
   from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#21 0x00007efd37af88e9 in FT_Render_Glyph () from /nix/store/34f2zjjnw7ynjmkg99wg3pz7p2qrnlnm-freetype-2.6.2/lib/libfreetype.so.6
#22 0x00007efd180a4cc2 in Java_sun_font_FreetypeFontScaler_getGlyphImageNative ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/libfontmanager.so
#23 0x00007efd180a5ea7 in Java_sun_font_FreetypeFontScaler_getGlyphMetricsNative ()
   from /nix/store/02v408db8m6c63cb62w8qwdlbwivpx5c-openjdk-8u76b00-jre/lib/openjdk/jre/lib/amd64/libfontmanager.so
```
