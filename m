From: "ibeex" <ibeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add darwin as supported platform for meld
Date: Tue, 02 Sep 2014 12:20:12 +0000
Message-ID: <3922.c54143132@nixpkgs.nixlore.dev>
In-Reply-To: <3922@nixpkgs.nixlore.dev>
References: <3922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3922#issuecomment-54143132
X-GitHub-Login: ibeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added Darvin as supported platform and tried installing, but it fails on dependency scrollkeeper
```
/nix/store/p5jnhjgxjzlvbvx141yfafk6ggkar85b-bash-4.2-p47/bin/sh ../libtool --mode=compile gcc -DHAVE_CONFIG_H -I. -I. -I.. -I/nix/store/687mjc9pmga68vir7innx1gj80f4rm71-libxml2-2.9.1/include/libxml2 -I/nix/store/525nrkgpzykhk6m05ab6gnznmy1bsd54-libxslt-1.1.28/include -I/nix/store/687mjc9pmga68vir7innx1gj80f4rm71-libxml2-2.9.1/include/libxml2  -DSCROLLKEEPER_STATEDIR=\""/nix/store/10kzrb8m3yjs2ghvjfn9d3sma8n79f3c-scrollkeeper-0.3.14/var"\"    -g -O2 -c -o error.lo `test -f 'error.c' || echo './'`error.c
gcc -DHAVE_CONFIG_H -I. -I. -I.. -I/nix/store/687mjc9pmga68vir7innx1gj80f4rm71-libxml2-2.9.1/include/libxml2 -I/nix/store/525nrkgpzykhk6m05ab6gnznmy1bsd54-libxslt-1.1.28/include -I/nix/store/687mjc9pmga68vir7innx1gj80f4rm71-libxml2-2.9.1/include/libxml2 -DSCROLLKEEPER_STATEDIR=\"/nix/store/10kzrb8m3yjs2ghvjfn9d3sma8n79f3c-scrollkeeper-0.3.14/var\" -g -O2 -c error.c  -fno-common -DPIC -o error.lo
error.c:25:21: fatal error: libintl.h: No such file or directory
 #include <libintl.h>
                     ^
compilation terminated.
make[2]: *** [error.lo] Error 1
make[2]: Leaving directory `/private/var/folders/r_/3_ggrn4n5wg60y0gk622k89h0000gn/T/nix-build-scrollkeeper-0.3.14.drv-0/scrollkeeper-0.3.14/libs'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/private/var/folders/r_/3_ggrn4n5wg60y0gk622k89h0000gn/T/nix-build-scrollkeeper-0.3.14.drv-0/scrollkeeper-0.3.14'
make: *** [all] Error 2
builder for ‘/nix/store/kvq19vfwsl87964zr7y7jms7kyzz51br-scrollkeeper-0.3.14.drv’ failed with exit code 2
cannot build derivation ‘/nix/store/nhnqbb4g4k25l3n05mb5zmb3vh50xw39-meld-1.8.6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nhnqbb4g4k25l3n05mb5zmb3vh50xw39-meld-1.8.6.drv’ failed
```
