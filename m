From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Fri, 03 Aug 2018 07:37:10 +0000
Message-ID: <17769.c410171644@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-410171644
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

what is strange is that even after unsetting NIX_TARGET_CFLAGS_COMPILE / NIX_CFLAGS_COMPILE, there is still glibc included (even though a env|grep  /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include won't return anything)
 ```
#include "..." search starts here:
#include <...> search starts here:
 /home/teto/mptcp/build/include
 /home/teto/mptcp/build/arch/x86/include/generated
 /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include
End of search list.

```
EDIT: the glibc include appears on clang commandline as `-idirafter /nix/store/z10kkr081zb02kyjw8ybf2s9zll49cvx-glibc-2.27-dev/include`
