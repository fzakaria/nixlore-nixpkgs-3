From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update MultiMC
Date: Tue, 20 Feb 2018 03:29:38 +0000
Message-ID: <35189.c366857406@nixpkgs.nixlore.dev>
In-Reply-To: <35189@nixpkgs.nixlore.dev>
References: <35189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35189#issuecomment-366857406
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating it briefly but there is something wrong with the C build that I cannot figure out:
It has something to do with the fact that quazip needs to be updated.
Maybe somebody can give this a shot :)
```
[ 18%] Building CXX object libraries/LocalPeer/CMakeFiles/LocalPeer.dir/src/LockedFile_unix.cpp.o
/tmp/nix-build-multimc-0.6.1.drv-0/source/libraries/classparser/src/classparser.cpp:21:24: fatal error: quazipfile.h: No such file or directory
 #include <quazipfile.h>
                        ^
compilation terminated.
make[2]: *** [libraries/classparser/CMakeFiles/MultiMC_classparser.dir/build.make:63: libraries/classparser/CMakeFiles/MultiMC_classparser.dir/src/classparser.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1274: libraries/classparser/CMakeFiles/MultiMC_classparser.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 19%] Building CXX object libraries/LocalPeer/CMakeFiles/LocalPeer.dir/LocalPeer_autogen/mocs_compilation.cpp.o
```
