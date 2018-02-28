From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 17.8 -> 18.1
Date: Wed, 28 Feb 2018 18:30:27 +0000
Message-ID: <36025.c369336194@nixpkgs.nixlore.dev>
In-Reply-To: <36025@nixpkgs.nixlore.dev>
References: <36025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36025#issuecomment-369336194
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36025&attempt_id=07cb889e-8dc3-4b2b-adfa-cf6a466684df)

Partial log (click to expand)
```
make[1]: Entering directory '/build/gsl-2.4/matrix'
make  test test_static
make[2]: Entering directory '/build/gsl-2.4/matrix'
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test.c
/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash ../libtool  --tag=CC   --mode=link gcc  -g -O2   -o test test.o libgslmatrix.la ../vector/libgslvector.la ../block/libgslblock.la ../ieee-utils/libgslieeeutils.la  ../err/libgslerr.la ../test/libgsltest.la ../sys/libgslsys.la ../utils/libutils.la -lm
libtool: link: gcc -g -O2 -o test test.o  ./.libs/libgslmatrix.a ../vector/.libs/libgslvector.a ../block/.libs/libgslblock.a ../ieee-utils/.libs/libgslieeeutils.a ../err/.libs/libgslerr.a ../test/.libs/libgsltest.a ../sys/.libs/libgslsys.a ../utils/.libs/libutils.a -lm
gcc -DHAVE_CONFIG_H -I. -I..  -I..   -g -O2 -c test_static.c
building of '/nix/store/vphhsb14n5nq6kbyihcz8xf93y0sgnzz-gsl-2.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/6n4gxmyw87ni2ghwlrpmgdfz49l7rq4q-snd-18.1.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6n4gxmyw87ni2ghwlrpmgdfz49l7rq4q-snd-18.1.drv' failed
```
