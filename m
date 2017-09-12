From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Tue, 12 Sep 2017 18:07:31 +0000
Message-ID: <29254.c328935682@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-328935682
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still seeing an issue with the build

```
clang -DHAVE_CONFIG_H -I. -I..  -I.. -I../include -I../include -I../VEX/pub -I../VEX/pub -DVGA_amd64=1 -DVGO_darwin=1 -DVGP_amd64_darwin=1 -DVGPV_amd64_darwin_vanilla=1 -I../coregrind -DVG_LIBDIR="\"/nix/store/kmrrafjalnj4mbc4b0ykxmbppp6f84cv-valgrind-3.13.0/lib/valgrind"\" -DVG_PLATFORM="\"amd64-darwin\""    -O2 -g -std=gnu99 -Wall -Wmissing-prototypes -Wshadow -Wpointer-arith -Wstrict-prototypes -Wmissing-declarations -Wcast-align -Wcast-qual -Wwrite-strings -Wempty-body -Wformat -Wformat-security -Wignored-qualifiers -fno-stack-protector -fno-strict-aliasing -fno-builtin -Wno-cast-align -Wno-self-assign -Wno-tautological-compare -mmacosx-version-min=10.6 -fno-stack-protector   -c -o m_syswrap/libcoregrind_amd64_darwin_a-syswrap-linux.o `test -f 'm_syswrap/syswrap-linux.c' || echo './'`m_syswrap/syswrap-linux.c
clang -DHAVE_CONFIG_H -I. -I..  -I.. -I../include -I../include -I../VEX/pub -I../VEX/pub -DVGA_amd64=1 -DVGO_darwin=1 -DVGP_amd64_darwin=1 -DVGPV_amd64_darwin_vanilla=1 -I../coregrind -DVG_LIBDIR="\"/nix/store/kmrrafjalnj4mbc4b0ykxmbppp6f84cv-valgrind-3.13.0/lib/valgrind"\" -DVG_PLATFORM="\"amd64-darwin\""    -O2 -g -std=gnu99 -Wall -Wmissing-prototypes -Wshadow -Wpointer-arith -Wstrict-prototypes -Wmissing-declarations -Wcast-align -Wcast-qual -Wwrite-strings -Wempty-body -Wformat -Wformat-security -Wignored-qualifiers -fno-stack-protector -fno-strict-aliasing -fno-builtin -Wno-cast-align -Wno-self-assign -Wno-tautological-compare -mmacosx-version-min=10.6 -fno-stack-protector   -c -o m_syswrap/libcoregrind_amd64_darwin_a-syswrap-linux-variants.o `test -f 'm_syswrap/syswrap-linux-variants.c' || echo './'`m_syswrap/syswrap-linux-variants.c
clang -DHAVE_CONFIG_H -I. -I..  -I.. -I../include -I../include -I../VEX/pub -I../VEX/pub -DVGA_amd64=1 -DVGO_darwin=1 -DVGP_amd64_darwin=1 -DVGPV_amd64_darwin_vanilla=1 -I../coregrind -DVG_LIBDIR="\"/nix/store/kmrrafjalnj4mbc4b0ykxmbppp6f84cv-valgrind-3.13.0/lib/valgrind"\" -DVG_PLATFORM="\"amd64-darwin\""    -O2 -g -std=gnu99 -Wall -Wmissing-prototypes -Wshadow -Wpointer-arith -Wstrict-prototypes -Wmissing-declarations -Wcast-align -Wcast-qual -Wwrite-strings -Wempty-body -Wformat -Wformat-security -Wignored-qualifiers -fno-stack-protector -fno-strict-aliasing -fno-builtin -Wno-cast-align -Wno-self-assign -Wno-tautological-compare -mmacosx-version-min=10.6 -fno-stack-protector   -c -o m_syswrap/libcoregrind_amd64_darwin_a-syswrap-darwin.o `test -f 'm_syswrap/syswrap-darwin.c' || echo './'`m_syswrap/syswrap-darwin.c
m_syswrap/syswrap-darwin.c:9869:8: error: unknown type name 'dyld_kernel_image_info_t'
       dyld_kernel_image_info_t dyld_cache_image;
       ^
1 error generated.
make[3]: *** [Makefile:5666: m_syswrap/libcoregrind_amd64_darwin_a-syswrap-darwin.o] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-valgrind-3.13.0.drv-0/valgrind-3.13.0/coregrind'
make[2]: *** [Makefile:1827: all] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-valgrind-3.13.0.drv-0/valgrind-3.13.0/coregrind'
make[1]: *** [Makefile:829: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-valgrind-3.13.0.drv-0/valgrind-3.13.0'
make: *** [Makefile:698: all] Error 2
builder for ‘/nix/store/c0x9gb1bknxnfhwl1b9f6b4sqgvvk2dr-valgrind-3.13.0.drv’ failed with exit code 2
```
