From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nss: cross compile support
Date: Tue, 26 Mar 2019 06:23:44 +0000
Message-ID: <58063.c476491633@nixpkgs.nixlore.dev>
In-Reply-To: <58063@nixpkgs.nixlore.dev>
References: <58063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58063#issuecomment-476491633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a regression though. The offending line looks like this:

```
#if defined (__i386__) || defined(__x86_64__)
#include "i386/_types.h"
#else
#error architecture not supported
#endif
```

I currently blame `CPU_ARCH` for that. I suppose in that case we should move it back to cross-compiling.
