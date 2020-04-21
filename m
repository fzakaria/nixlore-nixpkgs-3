From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] BLAS/LAPACK fix fallout from #83888
Date: Tue, 21 Apr 2020 01:18:47 +0000
Message-ID: <85636.c616893231@nixpkgs.nixlore.dev>
In-Reply-To: <85636@nixpkgs.nixlore.dev>
References: <85636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85636#issuecomment-616893231
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without any overlays, this appears to work; using the overlay for `mkl`, I run into this:

```
numexpr/numexpr_config.hpp:38:10: fatal error: mkl_vml.h: No su
ch file or directory
   38 | #include "mkl_vml.h"
      |          ^~~~~~~~~~~
compilation terminated.
In file included from numexpr/module.hpp:17,
                 from numexpr/interpreter.cpp:10:
numexpr/numexpr_config.hpp:38:10: fatal error: mkl_vml.h: No such file or directory
   38 | #include "mkl_vml.h"
      |          ^~~~~~~~~~~
compilation terminated.
In file included from numexpr/module.hpp:17,
 ```
building `python37Packages.numexpr`
