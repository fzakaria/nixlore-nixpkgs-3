From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 15:40:27 +0000
Message-ID: <66456.c520238013@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520238013
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Save this to `1.c`:
```
#include <stddef.h>
```
Run `nix-shell -p clang castxml` and compile the file with `clang`:
```
$ clang -c 1.c -v
...
clang -cc1 version 7.1.0 based upon LLVM 7.1.0 default target x86_64-unknown-linux-gnu
ignoring duplicate directory "/nix/store/bsdig6vdnmlxmvmqwg0hfvp3hvhb9myi-compiler-rt-7.1.0-dev/include"
ignoring duplicate directory "/nix/store/bsdig6vdnmlxmvmqwg0hfvp3hvhb9myi-compiler-rt-7.1.0-dev/include"
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/bsdig6vdnmlxmvmqwg0hfvp3hvhb9myi-compiler-rt-7.1.0-dev/include
 /nix/store/q82rffgvpsr3j1v009hf75yj2lhy91fl-clang-wrapper-7.1.0/resource-root/include
 /nix/store/bniand9afisrgrsfi7kr093334iv3ibv-glibc-2.27-dev/include
End of search list.
```
The file `/nix/store/q82rffgvpsr3j1v009hf75yj2lhy91fl-clang-wrapper-7.1.0/resource-root/include/stddef.h` is in the search list.

Run `castxml`:
```
$ castxml -v 1.c
...
clang -cc1 version 7.1.0 based upon LLVM 7.1.0 default target x86_64-unknown-linux-gnu
#include "..." search starts here:
#include <...> search starts here:
 /nix/store/k0dda3b4z4hz4vvfbid7lqpy7c91qjc1-CastXML-0.2.0/share/castxml/clang/include
End of search list.
1.c:1:10: fatal error: 'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
1 error generated.
```
The command
```
find /nix/store/k0dda3b4z4hz4vvfbid7lqpy7c91qjc1-CastXML-0.2.0/share/castxml/clang/include/ | grep -c stddef
```
outputs "0".

In Debian, CastXML package contains `/usr/share/castxml/clang/include/stddef.h`: https://packages.debian.org/sid/amd64/castxml/filelist
Debian has CastXML version `0.1+git20180702-3` according to https://packages.debian.org/sid/castxml
