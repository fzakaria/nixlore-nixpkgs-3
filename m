From: "stephane-rolland" <stephane-rolland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Thu, 30 May 2019 22:23:34 +0000
Message-ID: <29661.c497507151@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497507151
X-GitHub-Login: stephane-rolland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While looking around I have re-read the warning messages at the launching of `cling` and indeed they are related to gcc header files trying to include this <features.h> file. @veprbl with your experience of ROOT, don't you think it is strange that cling may rely on some gcc header files?
It may be unrelated, but I'm wondering.
```
In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/new:39:
In file included from /nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/c++config.h:533:
/nix/store/gfbrmbcswqnm7r8y9jx5v6wf2zjyzhhk-gcc-7.3.0/lib/gcc/x86_64-unknown-linux-gnu/7.3.0/../../../../include/c++/7.3.0/x86_64-unknown-linux-gnu/bits/os_defines.h:39:10: fatal error: 'features.h' file not found
#include <features.h>
```
