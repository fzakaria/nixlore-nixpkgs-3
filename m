From: "Amar1729" <Amar1729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix darwin build
Date: Thu, 24 Jan 2019 17:09:46 +0000
Message-ID: <49226.c457277525@nixpkgs.nixlore.dev>
In-Reply-To: <49226@nixpkgs.nixlore.dev>
References: <49226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49226#issuecomment-457277525
X-GitHub-Login: Amar1729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this PR on macOS High Sierra (10.13.6), but the build still fails for me (output below).
Seems like this is the problem:
`error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')`
But I don't know if that's an error upstream due to deprecated Mac libraries, or something that could be fixed with a different nix package.

```
$ git rev-parse HEAD
f9f8cfc0c567e5cf44a3b332ebf7c170839126dd

# full output is much longer but I can post it if needed
$ nix-build . -A firefox
...
/nix/store/jicg9d0a282yzcig82308jf016iy4qk7-Toolchains/XcodeDefault.xctoolchain/bin/clang -std=gnu99 -o Unified_c_security_manager_ssl0.o -c  -fvisibility=hidden -fvisibility-inlines-hidden -DNDEBUG=1 -DTRIMMED=1 -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES=True -DNSS_ENABLE_ECC=True '-DDLL_PREFIX="lib"' '-DDLL_SUFFIX=".dylib"' -DOS_POSIX=1 -DOS_MACOSX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/dom/base -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/dom/crypto -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/certverifier -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/pkix/include -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/dist/public/nss -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/ipc/ipdl/_ipdlheaders -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/chromium/src -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/glue -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/dist/include -I/nix/store/bd1k6y91v1m60ln2qx1wj82q87x3bzcp-nspr-4.20-dev/include -I/nix/store/1422hsbxy65z33ngdv6ny9r8kps73qxy-nss-3.39-dev/include/nss -I/nix/store/i50rzyblrv8rh54psjvcvf3r456522p3-pixman-0.34.0/include/pixman-1 -fPIC -include /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/mozilla-config.h -DMOZILLA_CLIENT -Qunused-arguments -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-strict-aliasing -ffunction-sections -fdata-sections -fno-math-errno -pthread -pipe -I/nix/store/4zzdjwr7s9pk2qjr32lb1fzhjk1wkvz9-icu4c-59.1-dev/include -g -O3 -fomit-frame-pointer -Qunused-arguments -Wall -Wempty-body -Wignored-qualifiers -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtype-limits -Wunreachable-code -Wunreachable-code-return -Wclass-varargs -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wstring-conversion -Wtautological-overlap-compare -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wformat -Wformat-security -Wno-gnu-zero-variadic-macro-arguments  -MD -MP -MF .deps/Unified_c_security_manager_ssl0.o.pp   /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl/Unified_c_security_manager_ssl0.c
/nix/store/jicg9d0a282yzcig82308jf016iy4qk7-Toolchains/XcodeDefault.xctoolchain/bin/clang++ -std=gnu++14 -o Unified_cpp_security_manager_ssl0.o -c  -fvisibility=hidden -fvisibility-inlines-hidden -DNDEBUG=1 -DTRIMMED=1 -DSSL_DISABLE_DEPRECATED_CIPHER_SUITE_NAMES=True -DNSS_ENABLE_ECC=True '-DDLL_PREFIX="lib"' '-DDLL_SUFFIX=".dylib"' -DOS_POSIX=1 -DOS_MACOSX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/dom/base -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/dom/crypto -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/certverifier -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/pkix/include -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/dist/public/nss -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/ipc/ipdl/_ipdlheaders -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/chromium/src -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/glue -I/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/dist/include -I/nix/store/bd1k6y91v1m60ln2qx1wj82q87x3bzcp-nspr-4.20-dev/include -I/nix/store/1422hsbxy65z33ngdv6ny9r8kps73qxy-nss-3.39-dev/include/nss -I/nix/store/i50rzyblrv8rh54psjvcvf3r456522p3-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/mozilla-config.h -Qunused-arguments -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Qunused-arguments -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtype-limits -Wunreachable-code -Wunreachable-code-return -Wwrite-strings -Wno-invalid-offsetof -Wclass-varargs -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wc++1z-compat -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wtautological-overlap-compare -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wformat -Wformat-security -Wno-gnu-zero-variadic-macro-arguments -Wno-unknown-warning-option -Wno-return-type-c-linkage -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -stdlib=libc++ -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/4zzdjwr7s9pk2qjr32lb1fzhjk1wkvz9-icu4c-59.1-dev/include -g -O3 -fomit-frame-pointer -Wextra -Wno-missing-field-initializers -Wno-unused-parameter  -MD -MP -MF .deps/Unified_cpp_security_manager_ssl0.o.pp   /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl/Unified_cpp_security_manager_ssl0.cpp
In file included from /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl/Unified_cpp_security_manager_ssl0.cpp:47:
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/EnterpriseRoots.cpp:214:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
  const CFStringRef keys[] = { kSecClass,
                               ^~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/EnterpriseRoots.cpp:215:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecMatchLimit,
                               ^~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/EnterpriseRoots.cpp:216:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecMatchPolicy,
                               ^~~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/EnterpriseRoots.cpp:217:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecMatchTrustedOnly };
                               ^~~~~~~~~~~~~~~~~~~~
In file included from /private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl/Unified_cpp_security_manager_ssl0.cpp:56:
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:81:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
  const CFStringRef keys[] = { kSecClass,
                               ^~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:82:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecAttrAccount,
                               ^~~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:83:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecValueData };
                               ^~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:128:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
  const CFStringRef keys[] = { kSecClass, kSecAttrAccount };
                               ^~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:128:43: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
  const CFStringRef keys[] = { kSecClass, kSecAttrAccount };
                                          ^~~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:165:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
  const CFStringRef keys[] = { kSecClass,
                               ^~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:166:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecAttrAccount,
                               ^~~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:167:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecMatchLimit,
                               ^~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:168:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecReturnAttributes,
                               ^~~~~~~~~~~~~~~~~~~~
/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/security/manager/ssl/KeychainSecret.cpp:169:32: error: cannot initialize an array element of type 'const CFStringRef' (aka 'const __CFString *const') with an lvalue of type 'const CFTypeRef' (aka 'const void *const')
                               kSecReturnData };
                               ^~~~~~~~~~~~~~
14 errors generated.
make[3]: *** [/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/config/rules.mk:1112: Unified_cpp_security_manager_ssl0.o] Error 1
make[3]: Leaving directory '/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/security/manager/ssl'
make[2]: *** [/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/config/recurse.mk:74: security/manager/ssl/target] Error 2
make[2]: Leaving directory '/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0'
make[1]: *** [/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0'
make: *** [/private/var/folders/zk/t4rzq9t166x94d10mr4r1zl5yb8l3y/T/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/config/rules.mk:432: default] Error 2
builder for '/nix/store/p089pzhsmdfgkkvynxmrz99mgz7cxk09-firefox-unwrapped-63.0.3.drv' failed with exit code 2
cannot build derivation '/nix/store/8sgg28ba0p4fsbcdzvsv21n1djx14h6c-Firefox-63.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8sgg28ba0p4fsbcdzvsv21n1djx14h6c-Firefox-63.0.3.drv' failed
```
