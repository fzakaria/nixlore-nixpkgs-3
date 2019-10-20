From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install next package in i686 nixos
Date: Sun, 20 Oct 2019 16:46:46 +0000
Message-ID: <70360.c544269577@nixpkgs.nixlore.dev>
In-Reply-To: <70360@nixpkgs.nixlore.dev>
References: <70360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70360#issuecomment-544269577
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, it seems that the webkitgtk package fails to build for i686:
```
lib/libWTFGTK.a(lib/../Source/WTF/wtf/CMakeFiles/WTF.dir/MediaTime.cpp.o):MediaTime.cpp:function WTF::MediaTime::setTimeScale(unsigned int, WTF::MediaTime::RoundingFlags): error: undefined reference to '__mulodi4'
lib/libWTFGTK.a(lib/../Source/WTF/wtf/CMakeFiles/WTF.dir/MediaTime.cpp.o):MediaTime.cpp:function WTF::MediaTime::operator*(int) const: error: undefined reference to '__mulodi4'
lib/libWTFGTK.a(lib/../Source/WTF/wtf/CMakeFiles/WTF.dir/MediaTime.cpp.o):MediaTime.cpp:function WTF::MediaTime::operator*(int) const: error: undefined reference to '__mulodi4'
lib/libWTFGTK.a(lib/../Source/WTF/wtf/CMakeFiles/WTF.dir/MediaTime.cpp.o):MediaTime.cpp:function WTF::MediaTime::compare(WTF::MediaTime const&) const: error: undefined reference to '__mulodi4'
clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
builder for '/nix/store/riigpncjzllb77s1syj0a580ylhwj6m5-webkitgtk-2.26.1.drv' failed with exit code 1
cannot build derivation '/nix/store/kbfwxz489yhbxl002k50m41s5y1k9m8l-next-gtk-webkit-1.3.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/akb1xi9rp9dlwczj4vzf16gfzjzdvl6w-next-1.3.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/akb1xi9rp9dlwczj4vzf16gfzjzdvl6w-next-1.3.4.drv' failed
```
