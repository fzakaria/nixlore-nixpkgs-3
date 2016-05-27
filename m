From: "srp" <srp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Update to latest stable and beta channel
Date: Fri, 27 May 2016 19:10:52 +0000
Message-ID: <15762.c222230054@nixpkgs.nixlore.dev>
In-Reply-To: <15762@nixpkgs.nixlore.dev>
References: <15762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15762#issuecomment-222230054
X-GitHub-Login: srp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error:

```
[8793/19266] CXX obj/third_party/pdfium/xfa/fxbarcode/qrcode/xfa.BC_QRCodeWriter.o
FAILED: g++ -MMD -MF obj/third_party/pdfium/xfa/fxbarcode/qrcode/xfa.BC_QRAlignmentPatternFinder.o.d -DPDF_ENABLE_XFA -DV8_DEPRECATION_WARNINGS -D_FILE_OFFSET_BITS=64 -DDISABLE_NACL -DCHROMIUM_BUILD -DCR_CLANG_REVISION=269902-1 -DUI_COMPOSITOR_IMAGE_TRANSPORT -DUSE_AURA=1 -DUSE_PANGO=1 -DUSE_CAIRO=1 -DUSE_DEFAULT_RENDER_THEME=1 -DUSE_LIBJPEG_TURBO=1 -DUSE_X11=1 -DUSE_CLIPBOARD_AURAX11=1 -DENABLE_WEBRTC=1 -DENABLE_MEDIA_ROUTER=1 -DUSE_PROPRIETARY_CODECS -DENABLE_PEPPER_CDMS -DENABLE_NOTIFICATIONS -DENABLE_TOPCHROME_MD=1 -DUSE_UDEV -DFIELDTRIAL_TESTING_ENABLED -DENABLE_TASK_MANAGER=1 -DENABLE_EXTENSIONS=1 -DENABLE_PDF=1 -DENABLE_PLUGINS=1 -DENABLE_SESSION_SERVICE=1 -DENABLE_THEMES=1 -DENABLE_PRINTING=1 -DENABLE_BASIC_PRINTING=1 -DENABLE_PRINT_PREVIEW=1 -DENABLE_SPELLCHECK=1 -DENABLE_CAPTIVE_PORTAL_DETECTION=1 -DENABLE_SUPERVISED_USERS=1 -DENABLE_MDNS=1 -DENABLE_SERVICE_DISCOVERY=1 -DENABLE_HANGOUT_SERVICES_EXTENSION=1 -DV8_USE_EXTERNAL_STARTUP_DATA -DFULL_SAFE_BROWSING -DSAFE_BROWSING_CSD -DSAFE_BROWSING_DB_LOCAL -DFT2_BUILD_LIBRARY -DUSE_LIBPCI=1 -DUSE_GLIB=1 -DUSE_NSS_CERTS=1 -DNDEBUG -DNVALGRIND -DDYNAMIC_ANNOTATIONS_ENABLED=0 -Igen -I../.. -I../../third_party/pdfium -I../../third_party/pdfium/third_party/freetype/include -I../../third_party/pdfium/third_party/freetype/include/freetype -I../../v8 -I../../v8/include -fno-stack-protector --param=ssp-buffer-size=4  -pthread -fno-strict-aliasing -Wno-extra -Wno-unused-parameter -Wno-missing-field-initializers -fvisibility=hidden -pipe -fPIC -Wno-unused-local-typedefs -m64 -march=x86-64 -O2 -fno-ident -fdata-sections -ffunction-sections -funwind-tables -fno-exceptions -fno-rtti -fno-threadsafe-statics -fvisibility-inlines-hidden -Wno-deprecated -std=gnu++11 -Wno-narrowing  -c ../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp -o obj/third_party/pdfium/xfa/fxbarcode/qrcode/xfa.BC_QRAlignmentPatternFinder.o
In file included from ../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.h:11:0,
                 from ../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp:26:
../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp: In member function 'CBC_QRAlignmentPattern* CBC_QRAlignmentPatternFinder::HandlePossibleCenter(const CFX_Int32Array&, int32_t, int32_t)':
../../third_party/pdfium/xfa/fxbarcode/utils.h:34:31: error: 'isnan' was not declared in this scope
 #define FXSYS_isnan(x) isnan(x)
                               ^
../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp:184:8: note: in expansion of macro 'FXSYS_isnan'
   if (!FXSYS_isnan(centerI)) {
        ^
../../third_party/pdfium/xfa/fxbarcode/utils.h:34:31: note: suggested alternative:
 #define FXSYS_isnan(x) isnan(x)
                               ^
../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp:184:8: note: in expansion of macro 'FXSYS_isnan'
   if (!FXSYS_isnan(centerI)) {
        ^
In file included from /nix/store/c7ipds48nb7sfzhb7vqp26rrllirxwxv-gcc-5.3.0/include/c++/5.3.0/random:38:0,
                 from /nix/store/c7ipds48nb7sfzhb7vqp26rrllirxwxv-gcc-5.3.0/include/c++/5.3.0/bits/stl_algo.h:66,
                 from /nix/store/c7ipds48nb7sfzhb7vqp26rrllirxwxv-gcc-5.3.0/include/c++/5.3.0/algorithm:62,
                 from ../../third_party/pdfium/core/fxcrt/include/fx_basic.h:10,
                 from ../../third_party/pdfium/xfa/fxbarcode/BC_ResultPoint.h:10,
                 from ../../third_party/pdfium/xfa/fxbarcode/qrcode/BC_QRAlignmentPatternFinder.cpp:23:
/nix/store/c7ipds48nb7sfzhb7vqp26rrllirxwxv-gcc-5.3.0/include/c++/5.3.0/cmath:641:5: note:   'std::isnan'
     isnan(_Tp __x)
     ^
ninja: build stopped: subcommand failed.
builder for ‘/nix/store/03ca5cb8c09d94hqaf63rvlkdbiag17c-chromium-52.0.2743.10.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/z8hngj8k1yxvkwsi7np88kh1mip1ilba-chromium-dev-52.0.2743.10.drv’: 1 dependencies couldn't be built
building path(s) ‘/nix/store/razxb981qzqq9x9aw8f2hsjkf9knfh9b-system-path’
cannot build derivation ‘/nix/store/8bx7llqdsnv90biba20nnzx2mknlaa1z-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/kr3r8s357f5xy2wd2wjp81ms1lpvx640-nixos-system-machine-16.03pre-git.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/aq7hn63klpdkjac3y9igacv2a8id39sf-nixos-vm.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/2khs9vgd9hl82749xzqqqij7pmhvd85a-nixos-test-driver-chromium-dev.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6121kcgzgx4vvcak4ywc6rdjckmkawcq-vm-test-run-chromium-dev.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6121kcgzgx4vvcak4ywc6rdjckmkawcq-vm-test-run-chromium-dev.drv’ failed
```
