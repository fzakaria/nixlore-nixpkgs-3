From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Tue, 09 Jan 2018 20:33:24 +0000
Message-ID: <33274.c356405658@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-356405658
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not related, probably, but noticed that the path for gcc libraries is wrong:

```
$ readelf -d /nix/store/xncpmad2d09vav32dbfs57ci40phgpgz-teamspeak-client-3.1.7/bin/.ts3client-wrapped|grep RPATH
 0x000000000000000f (RPATH)              Library rpath: [/nix/store/la2xxf4grdyf37a94ak28m7a61yjqzr9-zlib-1.2.11/lib:/nix/store/kqnvjj5vbcwd9d79m86s90f8hb9vali1-glib-2.54.2/lib:/nix/store/58gwbbsgql835943vgxqikny5wbpr4zx-libpng-apng-1.6.34/lib:/nix/store/ik0wyn7pzd93s2mz921crnhqg6i4pfah-freetype-2.7.1/lib:/nix/store/s05c5s040vvs82a4nb0vacsjv247s0av-libSM-1.2.2/lib:/nix/store/4fqm6rb4wnl3lbi9ahkhbcb66ghdfw40-libICE-1.0.9/lib:/nix/store/gfnhf30106lqf4dwvr9hxnyvlkznj1my-libXrender-0.9.10/lib:/nix/store/v8z56hjwli0yxqczzajg5fhi4n6vm65f-openssl-1.0.2n/lib:/nix/store/7xs3vrg1gwcx5wq47nvgsn5vii3qs4nx-libXrandr-1.5.1/lib:/nix/store/cmsyqmp9lsr835g74199y60cn6qkkmc7-libXfixes-5.0.2/lib:/nix/store/an1ms8xjr01pinw7dg836lbv24gmsdgv-libXcursor-1.1.15/lib:/nix/store/s3slry6yqs92slf1kwrz33n3ngwym30i-libXinerama-1.1.3/lib:/nix/store/lnx8y5dz42bzgarl0wwdbwsnl2xq5xfh-libxcb-1.12/lib:/nix/store/jh3apbkm9iiwfkjfl0agpr8x69wdy111-fontconfig-2.12.1-lib/lib:/nix/store/w7nbvpgaqfvdw3i1383agl5yw72fc8g1-libXext-1.3.3/lib:/nix/store/697dh7g650f1qd4aqpkn3zing0g1qgx7-libX11-1.6.5/lib:/nix/store/jbcka9davr83db817s9k5f6n2n5rcran-alsa-lib-1.1.5/lib:/nix/store/ac3qsx12i0jvm6wcam8yizar31kbdkv9-qtbase-5.6.3/lib:/nix/store/bv12bzcci35zni4ch0dj1bnfr9l4cvkh-qtwebengine-5.6.3/lib:/nix/store/sfa7i5pbpmz2s3bx7dabayqh5yi47i4j-qtwebchannel-5.6.3/lib:/nix/store/j0wqpjgywkmc15309cz306y5gvvyrazl-qtsvg-5.6.3/lib:/nix/store/ndnsk78mbl33bzap25mfgnm1wr5ch2dq-libpulseaudio-11.0/lib:/nix/store/8bzg1vgp6qwbs7jmh9wjgiflzjyvm2ig-quazip-0.7.1/lib:/nix/store/06kdww949mfp9pn84al4lmba6iybnr6s-libc++-4.0.1/lib:/nix/store/khvlmyz617vx229kv02qg7pljr9cldla-libc++abi-4.0.1/lib:/nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/lib64]
```

Look at the last path, which is `/nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/lib64`-- a rather unhelpful path to search for shared libraries:

```
$ ls /nix/store/yhbp3fy8bmkqziawl78srgzjwqyy91s1-gcc-6.4.0/lib64
gcc                libcilkrts.spec  libmpx.a           libssp_nonshared.a
libasan.a          libgomp.a        libmpx.spec        libstdc++.a
libasan_preinit.o  libgomp.spec     libmpxwrappers.a   libstdc++fs.a
libatomic.a        libitm.a         libquadmath.a      libsupc++.a
libcc1.a           libitm.spec      libsanitizer.spec  libtsan.a
libcilkrts.a       liblsan.a        libssp.a           libubsan.a
```

This is because of the way the path is constructed; instead it should just add `stdenv.cc.cc` to `deps` (or `gcc.cc` if using gcc's libraries is important).  This also lets us drop the `libDir` bit.

Doing this yields `...::/nix/store/yfkvvnp2ak44nlhfm4xq82i52kzrj4cc-gcc-6.4.0-lib/lib`, much better.
