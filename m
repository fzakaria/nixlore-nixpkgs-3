From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "How to install NixOS from Linux" instructions don't work
Date: Wed, 08 Feb 2017 04:49:15 +0000
Message-ID: <14680.c278228528@nixpkgs.nixlore.dev>
In-Reply-To: <14680@nixpkgs.nixlore.dev>
References: <14680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14680#issuecomment-278228528
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're making progress!

But `nixos-install` still fails.

```
cp /tmp/nix-build-gcc-5.4.0.drv-0/gcc-5.4.0/libstdc++-v3/config/abi/pre/gnu.ver libstdc++-symbols.ver.tmp
make[6]: *** No rule to make target '../src/c++98/libc++98convenience.la', needed by 'libstdc++.la'.  Stop.
make[6]: *** Waiting for unfinished jobs....
chmod +w libstdc++-symbols.ver.tmp
if test "x../../../../gcc-5.4.0/libstdc++-v3/config/abi/pre/float128.ver" != x; then \
  if grep '^# Appended to version file.' \
       ../../../../gcc-5.4.0/libstdc++-v3/config/abi/pre/float128.ver > /dev/null 2>&1; then \
    cat ../../../../gcc-5.4.0/libstdc++-v3/config/abi/pre/float128.ver >> libstdc++-symbols.ver.tmp; \
  else \
    sed -n '1,/DO NOT DELETE/p' libstdc++-symbols.ver.tmp > tmp.top; \
    sed -n '/DO NOT DELETE/,$p' libstdc++-symbols.ver.tmp > tmp.bottom; \
    cat tmp.top ../../../../gcc-5.4.0/libstdc++-v3/config/abi/pre/float128.ver tmp.bottom > libstdc++-symbols.ver.tmp; \
    rm tmp.top tmp.bottom; \
  fi; \
fi
```
[...]
```
make[6]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3/src'
Makefile:637: recipe for target 'all-recursive' failed
make[5]: *** [all-recursive] Error 1
make[5]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3/src'
Makefile:507: recipe for target 'all-recursive' failed
make[4]: *** [all-recursive] Error 1
make[4]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3'
Makefile:414: recipe for target 'all' failed
make[3]: *** [all] Error 2
make[3]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build/x86_64-unknown-linux-gnu/libstdc++-v3'
Makefile:13033: recipe for target 'all-stageprofile-target-libstdc++-v3' failed
make[2]: *** [all-stageprofile-target-libstdc++-v3] Error 2
make[2]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build'
Makefile:20345: recipe for target 'stageprofile-bubble' failed
make[1]: *** [stageprofile-bubble] Error 2
make[1]: Leaving directory '/tmp/nix-build-gcc-5.4.0.drv-0/build'
Makefile:20481: recipe for target 'profiledbootstrap' failed
make: *** [profiledbootstrap] Error 2
builder for ‘/nix/store/rlxvy2fhgpa9crv87zpaj9nkazzvqh6r-gcc-5.4.0.drv’ failed with exit code 2
```
[...]
```
error: build of ‘/nix/store/cjkjg31wyzd32si4bfgpkf3ln7wr1hjc-nixos-system-nixos-16.09pre-git.drv’ failed
```
