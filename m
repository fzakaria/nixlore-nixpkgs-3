From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Sat, 14 Jul 2018 15:20:08 +0000
Message-ID: <43442.c405030001@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-405030001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43442&attempt_id=7f59d4f3-13ed-4adf-9a4c-37c05a818c51)

Attempted: python

Partial log (click to expand)
```
gcc -pthread -fPIC -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -DHAVE_EXPAT_CONFIG_H=1 -DXML_POOR_ENTROPY=1 -DUSE_PYEXPAT_CAPI -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/./Modules/expat -I. -IInclude -I./Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15 -c /tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/_elementtree.c -o build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/_elementtree.o
gcc -pthread -shared -lgcc_s -lgcc_s -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fprofile-use -fprofile-correction build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/_elementtree.o -L. -lpython2.7 -o build/lib.linux-x86_64-2.7/_elementtree.so
building '_multibytecodec' extension
gcc -pthread -fPIC -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -I. -IInclude -I./Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15 -c /tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/multibytecodec.c -o build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/multibytecodec.o
gcc -pthread -shared -lgcc_s -lgcc_s -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fprofile-use -fprofile-correction build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/multibytecodec.o -L. -lpython2.7 -o build/lib.linux-x86_64-2.7/_multibytecodec.so
building '_codecs_kr' extension
gcc -pthread -fPIC -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -I. -IInclude -I./Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Include -I/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15 -c /tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/_codecs_kr.c -o build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/_codecs_kr.o
gcc -pthread -shared -lgcc_s -lgcc_s -fno-strict-aliasing -g -O2 -DNDEBUG -g -fwrapv -O3 -Wall -Wstrict-prototypes -fprofile-use -fprofile-correction build/temp.linux-x86_64-2.7/tmp/nix-build-python-2.7.15.drv-0/Python-2.7.15/Modules/cjkcodecs/_codecs_kr.o -L. -lpython2.7 -o build/lib.linux-x86_64-2.7/_codecs_kr.so
building of ‘/nix/store/mb1drg9p8s5pj6x7wnn1mgg53p2k0gx7-python-2.7.15.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/mb1drg9p8s5pj6x7wnn1mgg53p2k0gx7-python-2.7.15.drv’ failed
```
