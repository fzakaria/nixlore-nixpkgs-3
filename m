From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium dead on release 17.09?
Date: Wed, 21 Feb 2018 21:02:57 +0000
Message-ID: <35296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35296
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I look at https://hydra.nixos.org/build/69805372, it seems like the chromium build is broken for a nontrivial reason:

```
[12876/30173] ACTION //third_party/WebKit/public:android_mojo_bindings__generator(//build/toolchain/linux:x64)
[12877/30173] ACTION //third_party/WebKit/public:android_mojo_bindings__generator(//build/toolchain/linux:x64)
[12878/30173] STAMP obj/third_party/WebKit/common/mojo_bindings.inputdeps.stamp
[12879/30173] ACTION //third_party/WebKit/public:android_mojo_bindings__generator(//build/toolchain/linux:x64)
[12880/30173] STAMP obj/third_party/WebKit/public/android_mojo_bindings__generator.stamp
[12881/30173] STAMP obj/url/mojo/url_mojom_gurl__generator.inputdeps.stamp
[12882/30173] CXX obj/third_party/WebKit/common/mojo_bindings/message_port.mojom.o
FAILED: obj/third_party/WebKit/common/mojo_bindings/message_port.mojom.o 
g++ -MMD -MF obj/third_party/WebKit/common/mojo_bindings/message_port.mojom.o.d -DBLINK_COMMON_IMPLEMENTATION=1 -DBLINK_CORE_IMPLEMENTATION=1 -DV8_DEPRECATION_WARNINGS -DUSE_UDEV -DUSE_AURA=1 -DUSE_GLIB=1 -DUSE_NSS_CERTS=1 -DUSE_X11=1 -DFULL_SAFE_BROWSING -DSAFE_BROWSING_CSD -DSAFE_BROWSING_DB_LOCAL -DCHROMIUM_BUILD -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -D_LIBCPP_DISABLE_VISIBILITY_ANNOTATIONS -D_LIBCXXABI_DISABLE_VISIBILITY_ANNOTATIONS -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_32 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_26 -DU_USING_ICU_NAMESPACE=0 -DU_ENABLE_DYLOAD=0 -DU_STATIC_IMPLEMENTATION -DICU_UTIL_DATA_IMPL=ICU_UTIL_DATA_FILE -DUCHAR_TYPE=uint16_t -I../.. -Igen -I/nix/store/00wprg4rdsay4a73snv4qkjnhx7ls48l-glib-2.52.3-dev/include/glib-2.0 -I/nix/store/vmyh7mpa2nw3d2fs1lmj523z897gcj6i-glib-2.52.3/lib/glib-2.0/include -I../../third_party/ced/src -I../../third_party/icu/source/common -I../../third_party/icu/source/i18n -fno-strict-aliasing --param=ssp-buffer-size=4 -fstack-protector -Wno-builtin-macro-redefined -D__DATE__= -D__TIME__= -D__TIMESTAMP__= -funwind-tables -fPIC -pipe -pthread -m64 -march=x86-64 -Wall -Wno-unused-local-typedefs -Wno-maybe-uninitialized -Wno-deprecated-declarations -fno-delete-null-pointer-checks -Wno-missing-field-initializers -Wno-unused-parameter -O2 -fno-ident -fdata-sections -ffunction-sections -fno-omit-frame-pointer -g0 -fno-builtin-abs -fvisibility=hidden -std=gnu++14 -Wno-narrowing -fno-exceptions -fno-rtti -nostdinc++ -isystem../../buildtools/third_party/libc++/trunk/include -isystem../../buildtools/third_party/libc++abi/trunk/include -fvisibility-inlines-hidden -c gen/third_party/WebKit/common/message_port/message_port.mojom.cc -o obj/third_party/WebKit/common/mojo_bindings/message_port.mojom.o
In file included from gen/third_party/WebKit/common/message_port/message_port.mojom.cc:15:0:
gen/third_party/WebKit/common/message_port/message_port.mojom.h:38:55: fatal error: third_party/WebKit/common/blob/blob.mojom.h: No such file or directory
 #include "third_party/WebKit/common/blob/blob.mojom.h"
                                                       ^
compilation terminated.
[12883/30173] ACTION //third_party/WebKit/common:mojo_platform_bindings__generator(//build/toolchain/linux:x64)
[12884/30173] ACTION //url/mojo:url_mojom_gurl__generator(//build/toolchain/linux:x64)
[12885/30173] ACTION //third_party/WebKit/common:mojo_platform_bindings__generator(//build/toolchain/linux:x64)
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/pjw5zfwb359iylgj6r6i3760dq85wxkn-chromium-64.0.3282.167.drv’ failed with exit code 1
```

Which might be nondeterminism, because that same version seems to have built in the past for us. 

cc @bendlas who might know more. I can trigger a Hydra rebuild but I think that kills existing logs, right?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35296
