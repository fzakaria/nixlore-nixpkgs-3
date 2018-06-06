From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 03:29:25 +0000
Message-ID: <41320.c394928845@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394928845
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I'll undo `libbsd = netbsd.compat`.

I have noticed that having a direct or an indirect dependency on `netbsd.compat` adds `-include nbtool_config.h` to `NIX_CFLAGS_COMPILE` ([here](https://github.com/NixOS/nixpkgs/pull/38822/commits/31ef995e37ad4291afdaebb2c6480280fd058858#diff-28361b9a3eb5839e82a8ccdccc2a3c4cR15)), which prepends a lot of stuff to every compiled file, such as:
```
#define HAVE_ASPRINTF 1
#define HAVE_FEATURES_H 1
#define STDC_HEADERS 1

#include "compat_defs.h"

# ← from compat_defs.h

#if defined(__linux__) && HAVE_FEATURES_H
#include <features.h>
#undef _POSIX_SOURCE
#undef _POSIX_C_SOURCE
#define __USE_ISOC99 1
#endif

#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#undef btodb
#define btodb(x) ((x) << 9)
#undef setbit
#define	setbit(a,i)	((a)[(i)/NBBY] |= 1<<((i)%NBBY))
```
and e.g. this file compiles and runs:
```
int main() {
    puts("hello");
    return btodb(10);
}
```
Is this `-include` necessary? If it is, can it be limited to direct dependencies? It has high potential to introduce subtle breakages.
