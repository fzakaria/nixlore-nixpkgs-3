From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: fix firefox-esr-153 build on darwin
Date: Wed, 23 Dec 2026 05:51:49 +0000
Message-ID: <606215.c7981333995@nixpkgs.nixlore.dev>
In-Reply-To: <606215@nixpkgs.nixlore.dev>
References: <606215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606215#issuecomment-7981333995
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606215`
Commit: `e051f56f69d4012733c905a65b71ad171c3f83df`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- thunderbird-153-unwrapped (thunderbirdPackages.thunderbird-esr, thunderbirdPackages.thunderbird-153, thunderbird-esr-unwrapped)
- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- eyewitness

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- thunderbird-153-unwrapped (thunderbirdPackages.thunderbird-esr, thunderbird-esr-unwrapped)

  ✅ 2 packages built:

- firefox-esr-unwrapped (firefox-esr-153-unwrapped)
- eyewitness

---

thunderbird-153-unwrapped
<pre>      |                                                              ^~~~
/build/thunderbird-153.9.0/xpcom/string/nsTDependentString.h:110:63: warning: &#x27;lifetime_capture_by(this)&#x27; is deprecated; use &#x27;lifetime_capture_by_this&#x27; instead [-Wdeprecated-attributes]
  110 |   void Rebind(const char_type* aStart MOZ_LIFETIME_CAPTURE_BY(this),
      |                                                               ^~~~
/build/thunderbird-153.9.0/xpcom/string/nsTDependentString.h:111:61: warning: &#x27;lifetime_capture_by(this)&#x27; is deprecated; use &#x27;lifetime_capture_by_this&#x27; instead [-Wdeprecated-attributes]
  111 |               const char_type* aEnd MOZ_LIFETIME_CAPTURE_BY(this));
      |                                                             ^~~~
/build/mozbuild/srcdirs/thunderbird-153.9.0-e55ebc90fbfa/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavcodec.so
3 warnings generated.
chmod +x ../../../dist/bin/libmozavcodec.so
make[3]: Leaving directory &#x27;/build/thunderbird-153.9.0/objdir/media/ffvpx/libavcodec&#x27;
3 warnings generated.
3 warnings generated.
3 warnings generated.
make[3]: Leaving directory &#x27;/build/thunderbird-153.9.0/objdir/gfx/thebes&#x27;
make[3]: Entering directory &#x27;/build/thunderbird-153.9.0/objdir/toolkit/library/build&#x27;
toolkit/library/build/libxul.so
rm -f ../../../dist/bin/libxul.so
/nix/store/d9r5jnh1cfz2r9irpg96ragi89wnf6y0-clang-wrapper-23.1.6/bin/clang++ -std=gnu++20 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fdiagnostics-absolute-paths -fPIC -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O2 -fomit-frame-pointer -funwind-tables -shared -Wl,-z,defs -Wl,--gc-sections -Wl,-h,libxul.so -o ../../../dist/bin/libxul.so -Wl,@/build/thunderbird-153.9.0/objdir/toolkit/library/build/libxul_so.list  -B /build/thunderbird-153.9.0/objdir/build/unix/elfhack -Wl,--real-linker,/nix/store/z5mivb1h496xgqlh30vis52mkc70rad4-llvm-binutils-wrapper-23.1.6/bin/ld.lld -flto -Wl,-plugin-opt=-import-instr-limit=10 -Wl,-plugin-opt=-import-hot-multiplier=30 -Wl,--icf=safe -Wl,--build-id=sha1 -Wl,-z,noexecstack -Wl,-z,text -Wl,-z,relro -Wl,-z,now -Wl,-z,nocopyreloc -fuse-ld=lld -fstack-protector-strong -fstack-clash-protection -Wl,-rpath-link,/build/thunderbird-153.9.0/objdir/dist/bin  ../../../js/src/build/libjs_static.a ../../../build/pure_virtual/libpure_virtual.a ../../../x86_64-unknown-linux-gnu/release/libgkrust.a ../../../dist/bin/libmozsandbox.so ../../../dist/bin/libgkcodecs.so ../../../dist/bin/liblgpllibs.so ../../../dist/bin/libmozsqlite3.so ../../../dist/bin/libmozgtk.so ../../../dist/bin/libmozwayland.so -Wl,--version-script,libxul.so.symbols  -lresolv -ldl -lasound -lpthread -lc -L/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib -lffi -L/nix/store/xar20z4x0ng5ih5hf13b0m1rnw94lvng-nspr-4.40/lib -lplds4 -lplc4 -lnspr4 -L/nix/store/a355iqyh4f55dya7p99dvh8bxhp9haph-zlib-1.4/lib -lz -lm -L/nix/store/wvcwx7zcfr9w9dalpasrybn01mpk5f08-nss-3.125.1/lib64 -lssl3 -lsmime3 -lnss3 -lnssutil3 -lfreeblpriv3 -L/nix/store/w3lrvmdpyg6ywigakl1ghm0a36jl1g3y-freetype-2.14.3/lib -lfreetype -L/nix/store/gvmxs8mpyrqhnq7l0z79nxqyyiq4md0c-fontconfig-2.18.4-lib/lib -lfontconfig -L/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib -L/nix/store/h486sdcbbvjzc0m4rkw5dm0jmgap1hqg-gdk-pixbuf-2.44.8/lib -L/nix/store/rjfslmidx97pfqgnm1lkljqs8z9qbx9c-cairo-1.18.6/lib -L/nix/store/ksdnhjn5hs63cn523prvv5p9qrydfdiv-gtk+3-3.24.52/lib -L/nix/store/2nzddy8qwngmz3z0whyd1nns1l978yy1-at-spi2-core-2.62.1/lib -L/nix/store/w383bc6jyrp453y4b5qb3hf05r6wzmyz-pango-1.58.2/lib -L/nix/store/dw8hxlc338rnwhl4yjfgw4i1r7l2jikd-harfbuzz-14.5.1/lib -lgtk-3 -lgdk-3 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lrt -ljpeg -L/nix/store/9pww4ln64ywkc8rp7gam2dwygmkrghwd-libpng-apng-1.6.59/lib -lpng16 -L/nix/store/a1bx6nzy7w5ypqymaygny1lrxz0ph4dm-libwebp-1.6.0/lib -lwebp -lwebpdemux -L/nix/store/0v0mm56hkvqjpsbrv66lqdawxq2ng1fn-libevent-2.1.13/lib -levent -L/nix/store/h34066gc91fbxk427zd868zy7qxyq3la-libvpx-1.17.0/lib -lvpx -L/nix/store/6fmf3zp29i595vshfv10qln56m2ypww8-pixman-0.46.4/lib -lpixman-1 -L/nix/store/08c2qxhng9yl93c53nzhmw4zj1hc4a9s-dbus-1.16.4-lib/lib -ldbus-1 -L/nix/store/ziz0dipr2wy4j4vw0wkhr00vm43pi0fb-libxext-1.3.7/lib -L/nix/store/61yis2ssz66hfs3lkk5drff1byf5dx31-libx11-1.8.14/lib -L/nix/store/lcd9r30kxrp0c766gm71plgndhc8rbf1-libxcb-1.17.0/lib -L/nix/store/r9ma55jgahkzkr02r1fzi39czwkp1wkk-libxfixes-6.0.2/lib -L/nix/store/ms6b7pjc72j7f39gn169cqb3zvmi2pa8-libxrandr-1.5.5/lib -lxcb-shm -lX11-xcb -lX11 -lxcb -lXext -lXfixes -lXrandr
clang++: warning: argument unused during compilation: &#x27;-Wa,--compress-debug-sections&#x27; [-Wunused-command-line-argument]</pre>

firefox-esr-unwrapped
<pre>      |                                                             ^~~~
   Compiling glean-core v67.3.2
   Compiling glean v67.3.2
3 warnings generated.
warning: Unified_cpp_gfx_thebes1.cpp: function control flow change detected (hash mismatch) _ZN17gfxGraphiteShaper8ShutdownEv Hash = 742261418966908927 up to 10 count discarded [-Wbackend-plugin]
3 warnings generated.
4 warnings generated.
make[3]: Leaving directory &#x27;/build/firefox-153.9.0/objdir/gfx/thebes&#x27;
make[3]: Entering directory &#x27;/build/firefox-153.9.0/objdir/toolkit/library/build&#x27;
toolkit/library/build/libxul.so
rm -f ../../../dist/bin/libxul.so
/nix/store/d9r5jnh1cfz2r9irpg96ragi89wnf6y0-clang-wrapper-23.1.6/bin/clang++ -std=gnu++20 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstack-clash-protection -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fdiagnostics-absolute-paths -fPIC -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O3 -fomit-frame-pointer -funwind-tables -shared -Wl,-z,defs -Wl,--gc-sections -Wl,-h,libxul.so -o ../../../dist/bin/libxul.so -Wl,@/build/firefox-153.9.0/objdir/toolkit/library/build/libxul_so.list  -B /build/firefox-153.9.0/objdir/build/unix/elfhack -Wl,--real-linker,/nix/store/z5mivb1h496xgqlh30vis52mkc70rad4-llvm-binutils-wrapper-23.1.6/bin/ld.lld -flto -Wl,-plugin-opt=-import-instr-limit=10 -Wl,-plugin-opt=-import-hot-multiplier=30 -Wl,--icf=safe -Wl,--build-id=sha1 -Wl,-z,noexecstack -Wl,-z,text -Wl,-z,relro -Wl,-z,now -Wl,-z,nocopyreloc -fuse-ld=lld -fstack-protector-strong -fstack-clash-protection -Wl,-rpath-link,/build/firefox-153.9.0/objdir/dist/bin  ../../../js/src/build/libjs_static.a ../../../build/pure_virtual/libpure_virtual.a ../../../x86_64-unknown-linux-gnu/release/libgkrust.a ../../../dist/bin/libmozsandbox.so ../../../dist/bin/libgkcodecs.so ../../../dist/bin/liblgpllibs.so ../../../dist/bin/libmozsqlite3.so ../../../dist/bin/libmozgtk.so ../../../dist/bin/libmozwayland.so -Wl,--version-script,libxul.so.symbols  -lresolv -ldl -lX11 -lXcomposite -lXdamage -lXext -lXfixes -lXrandr -lXrender -lasound -lpthread -lc -L/nix/store/sbkixlys5sf8y4lkq497bpaw0knijcdk-libffi-3.8.1/lib -lffi -L/nix/store/xar20z4x0ng5ih5hf13b0m1rnw94lvng-nspr-4.40/lib -lplds4 -lplc4 -lnspr4 -L/nix/store/a355iqyh4f55dya7p99dvh8bxhp9haph-zlib-1.4/lib -lz -lm -L/nix/store/wvcwx7zcfr9w9dalpasrybn01mpk5f08-nss-3.125.1/lib64 -lssl3 -lsmime3 -lnss3 -lnssutil3 -lfreeblpriv3 -L/nix/store/w3lrvmdpyg6ywigakl1ghm0a36jl1g3y-freetype-2.14.3/lib -lfreetype -L/nix/store/gvmxs8mpyrqhnq7l0z79nxqyyiq4md0c-fontconfig-2.18.4-lib/lib -lfontconfig -L/nix/store/6rbmc3cha6plfjlzii95vic5c4xkkcrx-glib-2.90.1/lib -L/nix/store/h486sdcbbvjzc0m4rkw5dm0jmgap1hqg-gdk-pixbuf-2.44.8/lib -L/nix/store/rjfslmidx97pfqgnm1lkljqs8z9qbx9c-cairo-1.18.6/lib -L/nix/store/ksdnhjn5hs63cn523prvv5p9qrydfdiv-gtk+3-3.24.52/lib -L/nix/store/2nzddy8qwngmz3z0whyd1nns1l978yy1-at-spi2-core-2.62.1/lib -L/nix/store/w383bc6jyrp453y4b5qb3hf05r6wzmyz-pango-1.58.2/lib -L/nix/store/dw8hxlc338rnwhl4yjfgw4i1r7l2jikd-harfbuzz-14.5.1/lib -lgtk-3 -lgdk-3 -lpangocairo-1.0 -lpango-1.0 -lharfbuzz -latk-1.0 -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lrt -ljpeg -L/nix/store/9pww4ln64ywkc8rp7gam2dwygmkrghwd-libpng-apng-1.6.59/lib -lpng16 -L/nix/store/a1bx6nzy7w5ypqymaygny1lrxz0ph4dm-libwebp-1.6.0/lib -lwebp -lwebpdemux -L/nix/store/0v0mm56hkvqjpsbrv66lqdawxq2ng1fn-libevent-2.1.13/lib -levent -L/nix/store/h34066gc91fbxk427zd868zy7qxyq3la-libvpx-1.17.0/lib -lvpx -L/nix/store/6fmf3zp29i595vshfv10qln56m2ypww8-pixman-0.46.4/lib -lpixman-1 -L/nix/store/08c2qxhng9yl93c53nzhmw4zj1hc4a9s-dbus-1.16.4-lib/lib -ldbus-1 -L/nix/store/ziz0dipr2wy4j4vw0wkhr00vm43pi0fb-libxext-1.3.7/lib -L/nix/store/61yis2ssz66hfs3lkk5drff1byf5dx31-libx11-1.8.14/lib -L/nix/store/lcd9r30kxrp0c766gm71plgndhc8rbf1-libxcb-1.17.0/lib -L/nix/store/7919b905pbsgcff2yj83vx097dcnal8d-libxcomposite-0.4.7/lib -L/nix/store/r9ma55jgahkzkr02r1fzi39czwkp1wkk-libxfixes-6.0.2/lib -L/nix/store/aw0n4wfcgg6vrzwnrbbjjfmzpby9v3lj-libxcursor-1.2.3/lib -L/nix/store/ab4jmn9wrk15xrm65fss6ayppkh6l7p8-libxdamage-1.1.7/lib -L/nix/store/rppx3jl7hy6sdkakjrcydk0zkx87v3b8-libxi-1.8.4/lib -L/nix/store/ms6b7pjc72j7f39gn169cqb3zvmi2pa8-libxrandr-1.5.5/lib -lxcb-shm -lX11-xcb -lxcb -lXcursor -lXi
clang++: warning: argument unused during compilation: &#x27;-Wa,--compress-debug-sections&#x27; [-Wunused-command-line-argument]
warning: `crashreporter` (bin &quot;crashreporter&quot;) generated 1 warning (1 duplicate)
    Finished `release` profile [optimized] target(s) in 2m 45s
toolkit/crashreporter/client/app/crashreporter
:
../../../../config/nsinstall -R -m 755 &#x27;../../../../x86_64-unknown-linux-gnu/release/crashreporter&#x27; &#x27;../../../../dist/bin&#x27;
make[3]: Leaving directory &#x27;/build/firefox-153.9.0/objdir/toolkit/crashreporter/client/app&#x27;
ld.lld: warning: /nix/store/vcl03wprz13z197xl5bjsyi575bglqxg-gcc-16.2.0/include/c++/16.2.0/bits/stl_algobase.h:2100:7: loop not unrolled: the optimizer was unable to perform the requested transformation; the transformation might be disabled or specified as part of an unsupported transformation ordering</pre>

---

thunderbird-153-unwrapped
<pre>media/ffvpx/libavutil/libmozavutil.dylib
rm -f ../../../dist/bin/libmozavutil.dylib
/nix/store/aiyj4jyc37516gsb1xlwafphpidh36vl-clang-wrapper-23.1.6/bin/clang -isysroot /nix/store/0bfk759bwbvz6binmmhzngs8im7lvbcq-apple-sdk-26.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX26.sdk -mmacosx-version-min=14.0 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -pthread -ffunction-sections -fdata-sections -fno-math-errno -fdiagnostics-absolute-paths -fPIC -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavutil.dylib -Wl,@/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/media/ffvpx/libavutil/libmozavutil_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavutil.dylib.lto.o/  ../../../dist/bin/libgkcodecs.dylib -Wl,-exported_symbols_list,libmozavutil.dylib.symbols -dynamiclib -install_name @rpath/libmozavutil.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-7518-2202672136/mozbuild/srcdirs/thunderbird-153.9.0-da7976029770/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/liblgpllibs.dylib
chmod +x ../../../dist/bin/liblgpllibs.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/config/external/lgpllibs&#x27;
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/toolkit/library/build&#x27;
toolkit/library/build/XUL
rm -f ../../../dist/bin/XUL
/nix/store/aiyj4jyc37516gsb1xlwafphpidh36vl-clang-wrapper-23.1.6/bin/clang++ -isysroot /nix/store/0bfk759bwbvz6binmmhzngs8im7lvbcq-apple-sdk-26.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX26.sdk -mmacosx-version-min=14.0 -stdlib=libc++ -std=gnu++20 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fdiagnostics-absolute-paths -fPIC -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/XUL -Wl,@/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/toolkit/library/build/XUL.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -lresolv -Wl,-rpath,@executable_path/../Frameworks/ChannelPrefs.framework -Wl,-dead_strip  -Wl,-object_path_lto,XUL.lto.o/ ../../../js/src/build/libjs_static.a ../../../build/pure_virtual/libpure_virtual.a ../../../aarch64-apple-darwin/release/libgkrust.a ../../../dist/bin/libnss3.dylib ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/liblgpllibs.dylib ../../../dist/bin/ChannelPrefs ../../../dist/bin/libmozglue.dylib -Wl,-exported_symbols_list,XUL.symbols -dynamiclib -install_name @rpath/XUL -compatibility_version 1 -current_version 1  -framework AuthenticationServices -lbsm -framework IOSurface -framework IOKit -framework AudioToolbox -framework CoreMedia -framework VideoToolbox -Wl,-U,_VTRegisterSupplementalVideoDecoderIfAvailable -framework CoreFoundation -framework Accessibility -framework Vision -framework LocalAuthentication -framework Security -lm -framework AVFoundation -framework CoreVideo -framework Foundation -framework MediaPlayer -framework Metal -framework QuartzCore -framework AddressBook -framework AppKit -framework ApplicationServices -framework AudioUnit -framework Carbon -framework CoreAudio -framework CoreLocation -framework CoreMIDI -framework CoreServices -framework OpenGL -framework ServiceManagement -framework SystemConfiguration -weak_framework ScreenCaptureKit -lcups
/nix/var/nix/builds/nix-7518-2202672136/mozbuild/srcdirs/thunderbird-153.9.0-da7976029770/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavutil.dylib
chmod +x ../../../dist/bin/libmozavutil.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/media/ffvpx/libavutil&#x27;
make[3]: Entering directory &#x27;/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/media/ffvpx/libavcodec&#x27;
media/ffvpx/libavcodec/libmozavcodec.dylib
rm -f ../../../dist/bin/libmozavcodec.dylib
/nix/store/aiyj4jyc37516gsb1xlwafphpidh36vl-clang-wrapper-23.1.6/bin/clang++ -isysroot /nix/store/0bfk759bwbvz6binmmhzngs8im7lvbcq-apple-sdk-26.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX26.sdk -mmacosx-version-min=14.0 -stdlib=libc++ -std=gnu++20 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fstack-protector-strong -fstrict-flex-arrays=1 -fno-rtti -pthread -fno-sized-deallocation -fno-aligned-new -ffunction-sections -fdata-sections -fno-math-errno -fno-exceptions -fdiagnostics-absolute-paths -fPIC -gdwarf-4 -gsimple-template-names --start-no-unused-arguments -mllvm=-dwarf-linkage-names=Abstract --end-no-unused-arguments -O3 -fno-omit-frame-pointer -funwind-tables  -o ../../../dist/bin/libmozavcodec.dylib -Wl,@/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/media/ffvpx/libavcodec/libmozavcodec_dylib.list   -flto -Wl,-mllvm,-import-instr-limit=10 -Wl,-mllvm,-import-hot-multiplier=30 -fuse-ld=lld -fstack-protector-strong -Wl,-dead_strip  -Wl,-object_path_lto,libmozavcodec.dylib.lto.o/ ../../../build/pure_virtual/libpure_virtual.a ../../../dist/bin/libgkcodecs.dylib ../../../dist/bin/libmozavutil.dylib -Wl,-exported_symbols_list,libmozavcodec.dylib.symbols -dynamiclib -install_name @rpath/libmozavcodec.dylib -compatibility_version 1 -current_version 1  -lm
/nix/var/nix/builds/nix-7518-2202672136/mozbuild/srcdirs/thunderbird-153.9.0-da7976029770/_virtualenvs/build/bin/python -m mozbuild.action.check_binary ../../../dist/bin/libmozavcodec.dylib
chmod +x ../../../dist/bin/libmozavcodec.dylib
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-7518-2202672136/thunderbird-153.9.0/objdir/media/ffvpx/libavcodec&#x27;</pre>
