From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Assumed value of MB_LEN_MAX wrong with clang
Date: Thu, 23 Nov 2017 12:38:18 +0000
Message-ID: <26334.c346607841@nixpkgs.nixlore.dev>
In-Reply-To: <26334@nixpkgs.nixlore.dev>
References: <26334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26334#issuecomment-346607841
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, I had `NIX_x86_64_unknown_linux_gnu_CFLAGS_COMPILE=-I/run/current-system/sw/include` which shadowed the issue.

I have read this part of the gcc manual:
```
 The ISO C standard defines (in clause 4) two classes of conforming
implementation.  A "conforming hosted implementation" supports the whole
standard including all the library facilities; a "conforming
freestanding implementation" is only required to provide certain library
facilities: those in '<float.h>', '<limits.h>', '<stdarg.h>', and
'<stddef.h>'; since AMD1, also those in '<iso646.h>'; since C99, also
those in '<stdbool.h>' and '<stdint.h>'; and since C11, also those in
'<stdalign.h>' and '<stdnoreturn.h>'.  In addition, complex types, added
in C99, are not required for freestanding implementations.
```
It seems that there is no `#include <stdlib.h>` in the freestanding environment, and you should not expect it to compile unless you provide an include path with `stdlib.h` compatible with that environment.
