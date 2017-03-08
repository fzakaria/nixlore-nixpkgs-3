From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-PyQt: 5.6 -> 5.8
Date: Wed, 08 Mar 2017 09:22:18 +0000
Message-ID: <23485.c284989889@nixpkgs.nixlore.dev>
In-Reply-To: <23485@nixpkgs.nixlore.dev>
References: <23485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23485#issuecomment-284989889
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyqt4` depends directly on `sip`.

```
$ nix-build -A pythonPackages.pyqt4
...
b3y3vfl2p1ma-python2.7-sip-4.19.1/include -I/nix/store/l4v7h3zaiffrnqfqzy60f14h0s1mcp7a-python-2.7.13/include/python2.7 -I../../QtCore -I. -I. -o qpycore_chimera.o qpycore_chimera.cpp
qpycore_chimera.cpp: In member function 'void Chimera::set_flag()':
qpycore_chimera.cpp:557:22: error: 'pyqt4ClassTypeDef' was not declared in this scope
         _is_flag = ((pyqt4ClassTypeDef *)_type)->flags & 0x01;
                      ^
qpycore_chimera.cpp:557:41: error: expected primary-expression before ')' token
         _is_flag = ((pyqt4ClassTypeDef *)_type)->flags & 0x01;
                                         ^
qpycore_chimera.cpp:557:42: error: expected ')' before '_type'
         _is_flag = ((pyqt4ClassTypeDef *)_type)->flags & 0x01;
                                          ^
make[2]: *** [Makefile:290: qpycore_chimera.o] Error 1
make[2]: Leaving directory '/tmp/nix-build-python2.7-PyQt-x11-gpl-4.11.3.drv-0/PyQt-x11-gpl-4.11.3/qpy/QtCore'
make[1]: *** [Makefile:7: all] Error 2
make[1]: Leaving directory '/tmp/nix-build-python2.7-PyQt-x11-gpl-4.11.3.drv-0/PyQt-x11-gpl-4.11.3/qpy'
make: *** [Makefile:3: all] Error 2
builder for ‘/nix/store/x5b16hxjl1v4f0ynkkrvqi7vb77hsrc5-python2.7-PyQt-x11-gpl-4.11.3.drv’ failed with exit code 2
error: build of ‘/nix/store/x5b16hxjl1v4f0ynkkrvqi7vb77hsrc5-python2.7-PyQt-x11-gpl-4.11.3.drv’ failed
```
