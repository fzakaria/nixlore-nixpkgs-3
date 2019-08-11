From: "link2xt" <link2xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: castxml cannot find stddef.h under nix-shell
Date: Sun, 11 Aug 2019 11:36:20 +0000
Message-ID: <66456.c520221079@nixpkgs.nixlore.dev>
In-Reply-To: <66456@nixpkgs.nixlore.dev>
References: <66456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66456#issuecomment-520221079
X-GitHub-Login: link2xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bug is not even about `pygccxml`, I have reduced it to `castxml` only:
```
#!/usr/bin/env nix-shell
#!nix-shell -i sh -p castxml
cat >example.cc <<EOF
#include <wchar.h>
EOF
castxml
castxml --castxml-cc-gnu gcc example.cc
```
Output:
```
$ ./example
warning: argument unused during compilation: '-nostdlibinc' [-Wunused-command-line-argument]
In file included from example.cc:1:
/nix/store/bniand9afisrgrsfi7kr093334iv3ibv-glibc-2.27-dev/include/wchar.h:35:10: fatal error: 'stddef.h' file not found
#include <stddef.h>
         ^~~~~~~~~~
1 error generated.
```
