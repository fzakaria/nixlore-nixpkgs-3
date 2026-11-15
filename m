From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gn: 0-unstable-2026-08-14 -> 0-unstable-2026-11-06
Date: Sun, 15 Nov 2026 14:26:17 +0000
Message-ID: <571986.c6896068872@nixpkgs.nixlore.dev>
In-Reply-To: <571986@nixpkgs.nixlore.dev>
References: <571986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571986#issuecomment-6896068872
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115142617.WHwJPJIzi8Xe35xG7NuEoG2zgkMoxTWIqgs9ZVhr_zY@z>

`python3Packages.home-assistant-chip-wheels` fails to build now after the latest bump/force-push because of https://gn-review.googlesource.com/c/gn/+/27240. Other packages are likely also affected.

Marking as draft for now.

Upstream diff: https://gn.googlesource.com/gn/+log/510ec7992c30f172205792f190e96111a896ba8f..0035961837fbcfe875d855744b3eda4fd2eefb43?pretty=fuller

~~~
[5/561] ACTION //src/lib/support:gen_chip_version(//build/toolchain/custom:custom)
[6/561] c++ obj/src/lib/core/error.CHIPError.cpp.o
FAILED: [code=1] obj/src/lib/core/error.CHIPError.cpp.o
c++ -MMD -MF obj/src/lib/core/error.CHIPError.cpp.o.d -O0 -g2 -fno-common -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -fPIC -Wall -Werror -Wextra -Wshadow -Wunreachable-code -Wvla -Wformat -Wformat-nonliteral -Wformat-security -Wundef -Wno-deprecated-declarations -Wno-missing-field-initializers -Wno-unknown-warning-option -Wno-unused-parameter -Wno-cast-function-type -Wno-psabi -Wno-maybe-uninitialized -fdiagnostics-color -fno-strict-aliasing -fmacro-prefix-map=../../= -std=gnu++17 -frtti -Wnon-virtual-dtor -DCHIP_HAVE_CONFIG_H=1 -I../../src/include -I../../src -Igen/include -I/build/source -c ../../src/lib/core/CHIPError.cpp -o obj/src/lib/core/error.CHIPError.cpp.o
In file included from ../../src/lib/core/CHIPError.h:31,
                 from ../../src/lib/core/CHIPError.cpp:18:
../../src/lib/core/CHIPConfig.h:39:10: fatal error: core/CHIPBuildConfig.h: No such file or directory
   39 | #include <core/CHIPBuildConfig.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
~~~
