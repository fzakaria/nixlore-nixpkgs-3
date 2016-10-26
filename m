From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 07:53:34 +0000
Message-ID: <19859.c256275154@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256275154
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I narrowed the problem and created a little bash script to reproduce the problem outside a specific environment:
```
#!/usr/bin/env bash
set -x

cd /tmp
cat << EOF > hello.cpp
#include <cmath>
#include <stdio.h>
int main(int argc, char **argv) { printf("hello world\n"); }
EOF

CLANG_37=/nix/store/2ax8111lmn46l3b46vxg94sk92dkya14-clang-3.7.1
CLANG_38=/nix/store/ivxv157mcimqkqyvqkdgmrvz2l18zqjw-clang-3.8.1
LIBCXX_37=/nix/store/wvfsisx6b969z297c3dkb2yikkqxiyfd-libc++-3.7.1
LIBCXX_38=/nix/store/m3azisclqx55zb40lsa4kmsfnw1g7mm9-libc++-3.8.1
GLIBC=/nix/store/23vndix3mzcyw84kag06h8fh464g32nq-glibc-2.24
GLIBC_DEV=/nix/store/50xb5gyw4klzn6vwri1w30d1dv4iyjah-glibc-2.24-dev

# Works:
$CLANG_37/bin/clang++ -B$GLIBC/lib/ -L$GLIBC/lib/ hello.cpp -isystem $GLIBC_DEV/include -isystem $LIBCXX_37/include/c++/v1

# Fails:
$CLANG_38/bin/clang++ -B$GLIBC/lib/ -L$GLIBC/lib/ hello.cpp -isystem $GLIBC_DEV/include -isystem $LIBCXX_38/include/c++/v1

# Works:
$CLANG_38/bin/clang++ -B$GLIBC/lib/ -L$GLIBC/lib/ hello.cpp -isystem $LIBCXX_38/include/c++/v1 -isystem $GLIBC_DEV/include

```
I'm going to open an issue on llvm tracker...
