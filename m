From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] microcodeIntel: 20180312 -> 20180807 and iucode-tool: init at 2.3.1
Date: Thu, 16 Aug 2018 06:37:11 +0000
Message-ID: <45101.c413441350@nixpkgs.nixlore.dev>
In-Reply-To: <45101@nixpkgs.nixlore.dev>
References: <45101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45101#issuecomment-413441350
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45101&attempt_id=c009d5b4-28bc-4717-b342-c3a8c0118846)

Attempted: microcodeIntel

Partial log (click to expand)
```
iucode_tool.c:33:10: fatal error: cpuid.h: No such file or directory
 #include <cpuid.h>
          ^~~~~~~~~
compilation terminated.
make[1]: *** [Makefile:451: iucode_tool.o] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:330: all] Error 2
builder for '/nix/store/62jkkw824qhngbyk0jqra11jxl3agrwm-iucode-tool-2.3.1.drv' failed with exit code 2
cannot build derivation '/nix/store/6la51dhpaj4wsq6g79v97r0ayjp88kjg-microcode-intel-20180807.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6la51dhpaj4wsq6g79v97r0ayjp88kjg-microcode-intel-20180807.drv' failed
```
