From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't compile Firefox-64.0.2 on macos
Date: Tue, 15 Jan 2019 01:22:31 +0000
Message-ID: <53979.c454231328@nixpkgs.nixlore.dev>
In-Reply-To: <53979@nixpkgs.nixlore.dev>
References: <53979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53979#issuecomment-454231328
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So current fail is because of https://github.com/NixOS/nixpkgs/issues/53307 , so we would need to get rid of dconf dependency or fix it. And then firefox itself used to fail with
```
/nix/store/ky6lslcbxnqxx10hqzvayzkaakbk8i11-Toolchains/XcodeDefault.xctoolchain/bin/clang++ -std=gnu++14 -o nsLocalFileUnix.o -c  -fvisibility=hidden -fvisibility-inlines-hidden -DNDEBUG=1 -DTRIMMED=1 -DOS_POSIX=1 -DOS_MACOSX=1 -DSTATIC_EXPORTABLE_JS_API -DMOZ_HAS_MOZGLUE -DMOZILLA_INTERNAL_API -DIMPL_LIBXUL -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/xpcom/io -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/xpcom/io -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/ipc/ipdl/_ipdlheaders -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/chromium/src -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/ipc/glue -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/xpcom -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/xpcom/build -I/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/dist/include -I/nix/store/8v8qwz20qr31lvgsjx8v1cl4jjzfi1ca-nspr-4.20-dev/include -I/nix/store/238sfb51hw5q8nclawcjgz3r215l32lw-nss-3.40-dev/include/nss -I/nix/store/51326rsgszap76f79ddx1h5wzd2b4cx6-pixman-0.34.0/include/pixman-1 -fPIC -DMOZILLA_CLIENT -include /private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/obj-x86_64-apple-darwin17.7.0/mozilla-config.h -Qunused-arguments -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -Qunused-arguments -Wall -Wempty-body -Wignored-qualifiers -Woverloaded-virtual -Wpointer-arith -Wshadow-field-in-constructor-modified -Wsign-compare -Wtype-limits -Wunreachable-code -Wunreachable-code-return -Wwrite-strings -Wno-invalid-offsetof -Wclass-varargs -Wfloat-overflow-conversion -Wfloat-zero-conversion -Wloop-analysis -Wc++1z-compat -Wcomma -Wimplicit-fallthrough -Wstring-conversion -Wtautological-overlap-compare -Wno-inline-new-delete -Wno-error=deprecated-declarations -Wno-error=array-bounds -Wformat -Wformat-security -Wno-gnu-zero-variadic-macro-arguments -Wno-unknown-warning-option -Wno-return-type-c-linkage -fno-sized-deallocation -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=2 -fno-exceptions -fno-strict-aliasing -stdlib=libc++ -fno-rtti -ffunction-sections -fdata-sections -fno-exceptions -fno-math-errno -pthread -pipe -I/nix/store/2pqaggw8iyky3was9rlcbrmpjx26zxl8-icu4c-59.1-dev/include -g -O3 -fomit-frame-pointer  -MD -MP -MF .deps/nsLocalFileUnix.o.pp   /private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/xpcom/io/nsLocalFileUnix.cpp
/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/xpcom/io/nsLocalFileUnix.cpp:2365:26: error: no member named 'CFURLCreateFromFSRef' in the global namespace
  CFURLRef newURLRef = ::CFURLCreateFromFSRef(kCFAllocatorDefault, aFSRef);
                       ~~^
/private/tmp/nix-build-firefox-unwrapped-63.0.3.drv-0/firefox-63.0.3/xpcom/io/nsLocalFileUnix.cpp:2401:11: error: no member named 'CFURLGetFSRef' in the global namespace
    if (::CFURLGetFSRef(url, aResult)) {
        ~~^
2 errors generated.
```
Which seems to be a just another "cf-private" issue.
