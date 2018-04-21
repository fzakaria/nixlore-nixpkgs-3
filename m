From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano-wallet: init at 12.1
Date: Sat, 21 Apr 2018 19:33:24 +0000
Message-ID: <39295.c383323613@nixpkgs.nixlore.dev>
In-Reply-To: <39295@nixpkgs.nixlore.dev>
References: <39295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39295#issuecomment-383323613
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, solved that one and a bunch of other failures. Now I'm getting this error:
```

[ 94%] Building CXX object CMakeFiles/qt.dir/rai/qt/qt.cpp.o
In file included from /nix/store/8ba9lhzdr13w4vqpam9ss52cq5svrpbk-qtbase-5.10.1-dev/include/QtGui/QtGui:43:0,
                 from /build/source/rai/qt/qt.hpp:9,
                 from /build/source/rai/qt/qt.cpp:1:
/nix/store/8ba9lhzdr13w4vqpam9ss52cq5svrpbk-qtbase-5.10.1-dev/include/QtGui/qopengl.h:141:13: fatal error: GL/gl.h: No such file or directory
 #   include <GL/gl.h>
             ^~~~~~~~~
compilation terminated.
make[3]: *** [CMakeFiles/qt.dir/build.make:63: CMakeFiles/qt.dir/rai/qt/qt.cpp.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:634: CMakeFiles/qt.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:693: CMakeFiles/nano_wallet.dir/rule] Error 2
make: *** [Makefile:381: nano_wallet] Error 2
builder for '/nix/store/zbljdf8kx5nz404ki99aln0rjzh1ds6h-nano-wallet-12.1.drv' failed with exit code 2
error: build of '/nix/store/zbljdf8kx5nz404ki99aln0rjzh1ds6h-nano-wallet-12.1.drv' failed
```
I don't understand. As far as I understand, I've added GL/gl.h to include path...
