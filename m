From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Thu, 13 Apr 2023 12:55:46 +0000
Message-ID: <43890.c1506918571@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-1506918571
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @matthewbauer , hope you don't mind me resurrecting a (super) old PR. Do you manage to cross compile `file` to windows?

```
$ nix build -Lf. pkgsCross.mingw32.file
file-i686-w64-mingw32> /nix/store/3six896mnb1qxgc2k3aqaznnw0bqm3ip-i686-w64-mingw32-binutils-2.40/bin/i686-w64-mingw32-ld: .libs/funcs.o: in function `file_pipe_closexec':
file-i686-w64-mingw32> /build/file-5.44/src/funcs.c:884: undefined reference to `pipe'
file-i686-w64-mingw32> collect2: error: ld returned 1 exit status
file-i686-w64-mingw32> make[3]: *** [Makefile:500: libmagic.la] Error 1
file-i686-w64-mingw32> make[3]: Leaving directory '/build/file-5.44/src'
file-i686-w64-mingw32> make[2]: *** [Makefile:381: all] Error 2
file-i686-w64-mingw32> make[2]: Leaving directory '/build/file-5.44/src'
file-i686-w64-mingw32> make[1]: *** [Makefile:462: all-recursive] Error 1
file-i686-w64-mingw32> make[1]: Leaving directory '/build/file-5.44'
file-i686-w64-mingw32> make: *** [Makefile:371: all] Error 2
```
