From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc5 fails to build on darwin
Date: Thu, 11 Jan 2018 22:34:09 +0000
Message-ID: <33722.c357083765@nixpkgs.nixlore.dev>
In-Reply-To: <33722@nixpkgs.nixlore.dev>
References: <33722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33722#issuecomment-357083765
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After removing the patch and waiting many hours for a build, I'm at -
```
clang++   -O2 -I/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/include -B/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib/ -idirafter /nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/include -Wl,-rpath,/nix/store/rvrj5z5h3684p4jb20xkmpma3bb9gpqb-gcc-5.5.0-lib/lib -Wl,-L/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -Wl,-rpath -Wl,/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -Wl,-L/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -DIN_GCC    -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings   -DHAVE_CONFIG_H -DGENERATOR_FILE -static-libstdc++ -static-libgcc -Wl,-rpath,/nix/store/rvrj5z5h3684p4jb20xkmpma3bb9gpqb-gcc-5.5.0-lib/lib -Wl,-L/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -Wl,-rpath -Wl,/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -Wl,-L/nix/store/zk0kw320dn3dq56lpk7rgmf4pgk06g4f-Libsystem-osx-10.11.6/lib -o build/genchecksum \
    build/genchecksum.o .././libiberty/libiberty.a
clang-4.0: error: unsupported option '-static-libgcc'
make[2]: *** [Makefile:2615: build/genchecksum] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-gcc-5.5.0.drv-0/build/gcc'
make[1]: *** [Makefile:4376: all-gcc] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-gcc-5.5.0.drv-0/build'
make: *** [Makefile:18998: bootstrap] Error 2
builder for ‘/nix/store/jiphrbbhjwc71k3hrw231mdhmk484rfy-gcc-5.5.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/6rilwx2xsp5d6phl6id7plpnd24np5km-gcc-wrapper-5.5.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6rilwx2xsp5d6phl6id7plpnd24np5km-gcc-wrapper-5.5.0.drv’ failed
```
