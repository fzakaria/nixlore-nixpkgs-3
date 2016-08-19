From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat fails to build on OS X
Date: Fri, 19 Aug 2016 10:15:25 +0000
Message-ID: <9156.c240981648@nixpkgs.nixlore.dev>
In-Reply-To: <9156@nixpkgs.nixlore.dev>
References: <9156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9156#issuecomment-240981648
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sickill The issue you were seeing is only related to guile and weechat, not the nix build. You can find more information over at https://github.com/weechat/weechat/issues/769.

As for the actual nix build it is still failing for me with:

[ 64%] Building C object src/plugins/python/CMakeFiles/python.dir/weechat-python.o
[ 65%] Building C object src/plugins/python/CMakeFiles/python.dir/weechat-python-api.o
[ 65%] Linking C shared module python.so
ld: framework not found python
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: **\* [src/plugins/python/CMakeFiles/python.dir/build.make:122: src/plugins/python/python.so] Error 1
make[1]: **\* [CMakeFiles/Makefile2:978: src/plugins/python/CMakeFiles/python.dir/all] Error 2
make: **\* [Makefile:150: all] Error 2
builder for ‘/nix/store/x12k6ksb1a75x17f7r8cw0af4jgr06hn-weechat-1.5.drv’ failed with exit code 2
error: build of ‘/nix/store/x12k6ksb1a75x17f7r8cw0af4jgr06hn-weechat-1.5.drv’ failed

This issue is resolved by the change proposed by @tfheen in #13032

I think that change should be integrated as it seems to solve the build problems on OS X, but I haven't tested this on NixOS or Linux.
