From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium build is broken in 17.03 after b27d55b7989a2fe67851ba15cbe360b8818e6675
Date: Tue, 10 Oct 2017 11:37:34 +0000
Message-ID: <30275.c335444964@nixpkgs.nixlore.dev>
In-Reply-To: <30275@nixpkgs.nixlore.dev>
References: <30275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30275#issuecomment-335444964
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snippet from the build log
```
[1029/28385] STAMP obj/device/bluetooth/public/interfaces/interfaces__type_mappings.inputdeps.stamp
[1030/28385] ACTION //device/bluetooth/public/interfaces:interfaces__type_mappings(//build/toolchain/linux:x64)
[1031/28385] STAMP obj/device/bluetooth/public/interfaces/interfaces__type_mappings.stamp
[1032/28385] STAMP obj/device/bluetooth/public/interfaces/experimental_interfaces__type_mappings.inputdeps.stamp
[1033/28385] ACTION //device/bluetooth/public/interfaces:experimental_interfaces__type_mappings(//build/toolchain/linux:x64)
[1034/28385] STAMP obj/device/bluetooth/public/interfaces/experimental_interfaces__type_mappings.stamp
[1035/28385] STAMP obj/device/bluetooth/public/interfaces/interfaces_blink__type_mappings.inputdeps.stamp
[1036/28385] ACTION //device/bluetooth/public/interfaces:interfaces_blink__type_mappings(//build/toolchain/linux:x64)
[1037/28385] STAMP obj/device/bluetooth/public/interfaces/interfaces_blink__type_mappings.stamp
[1038/28385] CXX obj/device/base/base/features.o
[1039/28385] CXX obj/device/base/base/device_monitor_linux.o
[1040/28385] STAMP obj/crypto/crypto.inputdeps.stamp
[1041/28385] CXX obj/crypto/crypto/hmac.o
[1042/28385] CXX obj/crypto/crypto/nss_key_util.o
FAILED: obj/crypto/crypto/nss_key_util.o
g++ -MMD -MF obj/crypto/crypto/nss_key_util.o.d -DCRYPTO_IMPLEMENTATION -DV8_DEPRECATION_WARNINGS -DUSE_UDEV -DUSE_AURA=1 -DUSE_PANGO=1 -DUSE_CAIRO=1 -DUSE_GLIB=1 -DUSE_NSS_CERTS=1 -DUSE_X11=1 -DDISABLE_NACL -DFULL_SAFE_BROWSING -DSAFE_BROWSING_CSD -DSAFE_BROWSING_DB_LOCAL -DCHROMIUM_BUILD -DFIELDTRIAL_TESTING_ENABLED -D_FILE_OFFSET_BITS=64 -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D__STDC_CONSTANT_MACROS -D__STDC_FORMAT_MACROS -D_FORTIFY_SOURCE=2 -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -DGLIB_VERSION_MAX_ALLOWED=GLIB_VERSION_2_32 -DGLIB_VERSION_MIN_REQUIRED=GLIB_VERSION_2_26 -I../.. -Igen -I/nix/store/lsslsawcdq8kfcn368b21bac61khgbsa-glib-2.50.3-dev/include/glib-2.0 -I/nix/store/cvydyhj7lgwj45frsi942vrkwi7cx3b6-glib-2.50.3/lib/glib-2.0/include -I../../third_party/boringssl/src/include -I/nix/store/m1f2xxkiw0gdqqc61vbmn940fi9x82m1-nspr-4.16-dev/include -I/nix/store/60dydwc7zb8ry2bqdwx58mq0j55487a2-nss-3.32.1/include/nss -fno-strict-aliasing --param=ssp-buffer-size=4 -fstack-protector -Wno-builtin-macro-redefined -D__DATE__= -D__TIME__= -D__TIMESTAMP__= -funwind-tables -fPIC -pipe -pthread -fno-builtin-abs -m64 -march=x86-64 -Wall -Wno-unused-local-typedefs -Wno-maybe-uninitialized -Wno-missing-field-initializers -Wno-unused-parameter -O2 -fno-ident -fdata-sections -ffunction-sections -fomit-frame-pointer -g0 -fvisibility=hidden -std=gnu++11 -nostdinc++ -isystem../../buildtools/third_party/libc++/trunk/include -isystem../../buildtools/third_party/libc++abi/trunk/include -Wno-narrowing -fno-rtti -fno-exceptions -fvisibility-inlines-hidden -c ../../crypto/nss_key_util.cc -o obj/crypto/crypto/nss_key_util.o
In file included from ../../crypto/nss_key_util.h:14:0,
                 from ../../crypto/nss_key_util.cc:5:
../../crypto/scoped_nss_types.h:8:19: fatal error: keyhi.h: No such file or directory
compilation terminated.
ninja: build stopped: subcommand failed.

builder for '/nix/store/4gjsy5fjy46d049m45rczny64anns1dg-chromium-61.0.3163.79.drv' failed with exit code 1
cannot build derivation '/nix/store/3vd8w5fl71v4i9bfhaza03cszfizx3f1-chromium-61.0.3163.79.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3vd8w5fl71v4i9bfhaza03cszfizx3f1-chromium-61.0.3163.79.drv' failed
```
