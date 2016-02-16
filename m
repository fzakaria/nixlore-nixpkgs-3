From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RethinkDB 2.2.4 Build Failure Darwin
Date: Tue, 16 Feb 2016 08:45:44 +0000
Message-ID: <9216.c184578454@nixpkgs.nixlore.dev>
In-Reply-To: <9216@nixpkgs.nixlore.dev>
References: <9216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9216#issuecomment-184578454
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed (without updating this issue) but there is now another issue on Darwin with v2.2.4:

```
lders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build/out/x64.release/obj.target/v8_base/src/ic/x64/ic-compiler-x64.o /private/var/folders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build/out/x64.release/obj.target/v8_base/src/ic/x64/stub-cache-x64.o
Usage: /nix/store/n9s1gn8hrxgkz26kz5r5813pyw3c21ri-libtool-2.4.6/bin/libtool [OPTION]... [MODE-ARG]...
Try 'libtool --help' for more information.
libtool:   error: unrecognised option: '-static'
tools/gyp/v8_base.target.x64.release.mk:479: recipe for target '/private/var/folders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build/out/x64.release/libv8_base.a' failed
make[3]: *** [/private/var/folders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build/out/x64.release/libv8_base.a] Error 1
make[3]: Leaving directory '/private/var/folders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build/out'
Makefile:286: recipe for target 'x64.release' failed
make[2]: *** [x64.release] Error 2
make[2]: Leaving directory '/private/var/folders/g4/76q469c16sg48h2xcl17lm900000gn/T/nix-build-rethinkdb-2.2.4.drv-0/rethinkdb-2.2.4/build/external/v8_3.30.33.16/build'
```

It cannot build v8, which is an extra dependency it builds itself (that is, if you change the `meta.platforms` to include Darwin, because it was excluded).

@thoughtpolice, @bluescreen303, @pikajude, any ideas? Do you know why it is building v8 in the first place, is there a way to use the one from nixpkgs?
