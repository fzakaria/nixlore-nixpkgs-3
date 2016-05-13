From: "cablehead" <cablehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build gcc on OSX El Capitan
Date: Fri, 13 May 2016 18:54:42 +0000
Message-ID: <14812.c219130033@nixpkgs.nixlore.dev>
In-Reply-To: <14812@nixpkgs.nixlore.dev>
References: <14812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14812#issuecomment-219130033
X-GitHub-Login: cablehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure I'm also seeing this.

I'm trying to install ragel on osx 10.9. It fails trying to build gcc-5.3.0

```
ld: library not found for -lc
collect2: error: ld returned 1 exit status
Makefile:947: recipe for target 'libgcc_s.dylib' failed
make[3]: *** [libgcc_s.dylib] Error 1
make[3]: Leaving directory '/private/var/folders/20/7hdvppyj0g73z01r5fqmvw7c0000gn/T/nix-build-gcc-5.3.0.drv-0/build/x86_64-apple-darwin13.4.0/libgcc'
Makefile:14829: recipe for target 'all-stage1-target-libgcc' failed
make[2]: *** [all-stage1-target-libgcc] Error 2
make[2]: Leaving directory '/private/var/folders/20/7hdvppyj0g73z01r5fqmvw7c0000gn/T/nix-build-gcc-5.3.0.drv-0/build'
Makefile:19039: recipe for target 'stage1-bubble' failed
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory '/private/var/folders/20/7hdvppyj0g73z01r5fqmvw7c0000gn/T/nix-build-gcc-5.3.0.drv-0/build'
Makefile:19343: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
builder for ‘/nix/store/4b1m5271ks3hzw9c7db2f195r93zsz6g-gcc-5.3.0.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/im9lrvna49ryyvcv6kd9m1pja825qp10-gcc-wrapper-5.3.0.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/365ndx3r37h03rivn1lilzfkb255wxnj-ragel-7.0.0.6.tar.gz’
cannot build derivation ‘/nix/store/575qh9752959j0sr06kcydriimxzxxrp-colm-0.13.0.3.drv’: 1 dependencies couldn't be built
killing process 50954
cannot build derivation ‘/nix/store/jcnnp4zmfsg9rpja33121df0sv4v2njy-ragel-7.0.0.6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jcnnp4zmfsg9rpja33121df0sv4v2njy-ragel-7.0.0.6.drv’ failed
```

@copumpkin where would you start to investigate this?
