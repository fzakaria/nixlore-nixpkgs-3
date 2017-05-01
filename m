From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgraded MinGW-W64 to stable version 5.0.3
Date: Mon, 01 May 2017 12:54:28 +0000
Message-ID: <24985.c298329265@nixpkgs.nixlore.dev>
In-Reply-To: <24985@nixpkgs.nixlore.dev>
References: <24985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24985#issuecomment-298329265
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would break 32-bit builds, as `gcc-5.4.0-i686-pc-mingw32-stage-final` fails with:
```
checking for -rdynamic... g++   -g -O2 -DIN_GCC  -DCROSS_DIRECTORY_STRUCTURE  -fno-exceptions -fno-rtti -fasynchronous-unwind-tables -W -Wall -Wno-narrowing -Wwrite-strings -Wcast-qual -Wmissing-format-attribute -Woverloaded-virtual -pedantic -Wno-long-long -Wno-variadic-macros -Wno-overlength-strings   -DHAVE_CONFIG_H -DGENERATOR_FILE -static-libstdc++ -static-libgcc  -o build/genmatch \
    build/genmatch.o ../build-x86_64-unknown-linux-gnu/libcpp/libcpp.a build/errors.o build/vec.o build/hash-table.o ../build-x86_64-unknown-linux-gnu/libiberty/libiberty.a
yes
checking for library containing dlopen... genattr: Internal error: abort in copy_rtx, at rtl.c:356
make[2]: *** [Makefile:2130: s-attr] Error 1
make[2]: *** Waiting for unfinished jobs....
```

You can test quickly e.g. by `nix-build pkgs/top-level/release-cross.nix -Q -A crossMingw32.libtool`.
