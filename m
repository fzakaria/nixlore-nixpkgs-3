From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Add ungoogled flag to enable ungoogled-chromium patches
Date: Tue, 11 Dec 2018 23:01:46 +0000
Message-ID: <51195.c446395921@nixpkgs.nixlore.dev>
In-Reply-To: <51195@nixpkgs.nixlore.dev>
References: <51195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51195#issuecomment-446395921
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added some more commits. Now the build fails at
```
[18469/18469] LINK ./chrome
FAILED: chrome
python "../../build/toolchain/gcc_link_wrapper.py" --output="./chrome" -- clang++ -pie -Wl,--version-script=../../build/linux/chrome.map -fPIC -Wl,-z,noexecstack -Wl,-z,now -Wl,-z,relro -Wl,-z,defs -Wl,--no-as-needed -fuse-ld=gold -B/nix/store/z7fadhim7jrdz5fbqqssbsk50bl3iv2x-clang-wrapper-7.0.0/bin -m64 -Wl,-O2 -Wl,--gc-sections -rdynamic -Wl,-rpath-link=. -Wl,--disable-new-dtags -L/nix/store/74jjpddizvlay59v5dswxnplb0fgj6xl-glib-2.58.1/lib -L/nix/store/7q7hglda3r28lk30pqpl4fjzqbmcsy7k-icu4c-59.1/lib -L/nix/store/3q4i78kg7sm1nbws944vs3f7nq8czmw1-nspr-4.20/lib -L/nix/store/givkbf32y4516cfga4zxrpa10xghvgnp-nss-3.40.1/lib64 -L/nix/store/8wxmwa36pri3v0mvgzxzxg62dy1vpjq3-libva-2.3.0/lib -L/nix/store/d8105y30rlr10l6g27xml6d86qzgd6yn-libxml2-2.9.8/lib -L/nix/store/wkby3nkhwx75dbydc9hqjvndr7nsa7vi-dbus-1.12.10-lib/lib -L/nix/store/6hsjkkbpfk79hbdb3ffm4f640sgs5abm-libvpx-1.7.0/lib -L/nix/store/mva8acq88gxkyp47n07fn68k2w2aqhav-libopus-1.3/lib -L/nix/store/f3l96d1br38kdlif8b5031wc6lal3n38-libpng-apng-1.6.35/lib -L/nix/store/ma27f3n6h01ppxbl6h1igdywhvy4cmr1-zlib-1.2.11/lib -L/nix/store/i7bp1pxj9l49y5m7z3hbmp0lnygk1r2h-libwebp-1.0.1/lib -L/nix/store/vi5w51dnngnfh82afxr14vp5dasfhqxb-freetype-2.9/lib -L/nix/store/5dxcisxnk8xk783wgc0irf4mgb1pnzw1-harfbuzz-2.1.0/lib -L/nix/store/4fm4nw0wdasn6jyk80w732dpaccjmi9i-libdrm-2.4.96/lib -L/nix/store/q8pfgaiv5ba7gahcbc3r29z5psqq0wvn-libpulseaudio-12.2/lib -L/nix/store/hb8pfd6cvzsmzh66cs9cgh182q4rszla-ffmpeg-4.0.2/lib -L/nix/store/bigi6na0g7pfsg59dw0aqspwqqrpkh1r-cairo-1.16.0/lib -L/nix/store/sb9k455qjghsfznbx23ss0w7s6j7vml1-pango-1.42.4/lib -L/nix/store/hgq6336b1h68gjnnisqd52jw3qd6smz1-atk-2.30.0/lib -L/nix/store/zp10w11mk5nragsn8j4cdxfhlkb698cr-at-spi2-atk-2.30.0/lib -L/nix/store/6qmc93llzj5x6md057bvmld0y9yk20vh-flac-1.3.2/lib -L/nix/store/s5r2l2b2g4rzdfm679jbw9svjqfjhsz6-gdk-pixbuf-2.38.0/lib -L/nix/store/49926y8zcfra58dksmhjvv0ffrhv27g4-gtk+3-3.24.1/lib -L/nix/store/xs52mrqff9pjhvrjxf9ln0zd2d97kv8c-libxslt-1.1.32/lib -L/nix/store/4avwa2a566ihd7m3v478a77kmg9jrhzm-lcms2-2.9/lib -o "./chrome" -Wl,--start-group @"./chrome.rsp"  -Wl,--end-group   -latomic -ldl -lpthread -lrt -lX11 -lX11-xcb -lxcb -lXcomposite -lXcursor -lXdamage -lXext -lXfixes -lXi -lXrender -lXtst -lgmodule-2.0 -lgobject-2.0 -lgthread-2.0 -lglib-2.0 -licui18n -licuuc -licudata -lsmime3 -lnss3 -lnssutil3 -lplds4 -lplc4 -lnspr4 -lva -lcups -lz -lm -lcrypt -lxml2 -lexpat -lfontconfig -ldbus-1 -levent -lresolv -ljpeg -lvpx -lopus -lXss -lpng16 -lwebpdemux -lwebpmux -lwebp -lfreetype -lharfbuzz -ldrm -lXrandr -lasound -lpulse -lavcodec -lavformat -lavutil -lsnappy -lpangocairo-1.0 -lpango-1.0 -lcairo -lpci -latk-1.0 -latk-bridge-2.0 -lFLAC -lminizip -lgtk-3 -lgdk-3 -lcairo-gobject -lgdk_pixbuf-2.0 -lgio-2.0 -lxslt -llcms2
/nix/store/8rnh2n15w4wlz14wlg41b7mh8xjwjmsm-binutils-2.30/bin/ld.gold: error: /nix/store/10sp329j4mg8jbvmxckczz2zxy55l544-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../lib64/libatomic.a(glfree.o): requires unsupported dynamic reloc 11; recompile with -fPIC
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
I suspect, this is due to linking with `gold`. `ungoogled-chromium` would normally be built with `lld`, unfortunately, this also produces errors:
```
ld.lld: error: can't create dynamic relocation R_X86_64_64 against local symbol in readonly segment; recompile object files with -fPIC or pass '-Wl,-z,notext' to allow text relocations in the output
>>> defined in /nix/store/10sp329j4mg8jbvmxckczz2zxy55l544-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../lib64/libatomic.a(gload.o)
>>> referenced by gload.o:(.rodata+0x80) in archive /nix/store/10sp329j4mg8jbvmxckczz2zxy55l544-gcc-7.3.0/lib64/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../lib64/libatomic.a
```
passing `-z,notext` leads to
```
[80/121] ACTION //v8:run_torque(//build/toolchain/linux/unbundle:default)
FAILED: gen/v8/torque-generated/builtin-definitions-from-dsl.h gen/v8/torque-generated/builtins-base-from-dsl-gen.cc gen/v8/torque-generated/builtins-base-from-dsl-gen.h gen/v8/torque-generated/builtins-array-from-dsl-gen.cc gen/v8/torque-generated/builtins-array-from-dsl-gen.h gen/v8/torque-generated/builtins-typed-array-from-dsl-gen.cc gen/v8/torque-generated/builtins-typed-array-from-dsl-gen.h gen/v8/torque-generated/builtins-data-view-from-dsl-gen.cc gen/v8/torque-generated/builtins-data-view-from-dsl-gen.h gen/v8/torque-generated/builtins-test-from-dsl-gen.cc gen/v8/torque-generated/builtins-test-from-dsl-gen.h
python ../../v8/tools/run.py ./torque -o gen/v8/torque-generated ../../v8/src/builtins/base.tq ../../v8/src/builtins/array.tq ../../v8/src/builtins/array-copywithin.tq ../../v8/src/builtins/array-foreach.tq ../../v8/src/builtins/array-reverse.tq ../../v8/src/builtins/typed-array.tq ../../v8/src/builtins/data-view.tq ../../v8/test/torque/test-torque.tq ../../v8/third_party/v8/builtins/array-sort.tq
```
passing `is_official_build = false` gets rid of those early warnings, but produces more errors during the build (odd, because this is the default for nixos chromium)

I'll give it a final shot to compile with `gold` and `-z,notext` because those errors looked pretty similar.
