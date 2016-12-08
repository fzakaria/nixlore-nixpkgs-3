From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.libunwind: fix install phase
Date: Thu, 08 Dec 2016 22:25:12 +0000
Message-ID: <21003.c265874321@nixpkgs.nixlore.dev>
In-Reply-To: <21003@nixpkgs.nixlore.dev>
References: <21003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21003#issuecomment-265874321
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Indeed, I try to build `julia` (which used to build correctly).

Now, the error is as follows:

```
In file included from /nix/store/z5cz1s68y8ixpcqk3nzsncc42jlslg6v-libunwind-osx-10.11.6/include/libunwind.h:23:
/nix/store/z5cz1s68y8ixpcqk3nzsncc42jlslg6v-libunwind-osx-10.11.6/include/libunwind-x86_64.h:127:10: fatal error: 'libunwind-common.h' file not found
#include "libunwind-common.h"
```

So `libunwind.h` is there, but some files it relies on are not.
