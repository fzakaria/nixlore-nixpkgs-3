From: "hlandau" <hlandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Thu, 24 Jan 2019 04:39:14 +0000
Message-ID: <30670.c457064577@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-457064577
X-GitHub-Login: hlandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue still seems to be occurring.
```
nix-shell -p clang
$ echo '#include <cstddef>' > x.cpp
$ clang ./x.cpp
./x.cpp:1:10: fatal error: 'cstddef' file not found
#include <cstddef>
         ^~~~~~~~~
1 error generated.
```
Also happens inside a clangStdenv.
