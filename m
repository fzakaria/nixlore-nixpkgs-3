From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE print manager fails to build
Date: Wed, 13 Nov 2019 11:06:33 +0000
Message-ID: <73334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73334
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
In file included from /nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/ipp.h:18,
                 from /nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/cups.h:27,
                 from /build/print-manager-19.08.2/libkcups/KCupsConnection.h:34,
                 from /build/print-manager-19.08.2/libkcups/KCupsConnection.cpp:22:
/nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/http.h:477:13: note: declared here
 extern int  httpReconnect(http_t *http) _CUPS_DEPRECATED_1_6_MSG("Use httpReconnect2 instead.");
             ^~~~~~~~~~~~~
/build/print-manager-19.08.2/libkcups/KCupsConnection.cpp:793:44: warning: 'int httpReconnect(http_t*)' is deprecated: Use httpReconnect2 instead. [-Wdeprecated-declarations]
         if (httpReconnect(CUPS_HTTP_DEFAULT)) {
                                            ^
In file included from /nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/ipp.h:18,
                 from /nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/cups.h:27,
                 from /build/print-manager-19.08.2/libkcups/KCupsConnection.h:34,
                 from /build/print-manager-19.08.2/libkcups/KCupsConnection.cpp:22:
/nix/store/y0g93j7s8k24vdp6d1ygvv3yzb3252j2-cups-2.3.0-dev/include/cups/http.h:477:13: note: declared here
 extern int  httpReconnect(http_t *http) _CUPS_DEPRECATED_1_6_MSG("Use httpReconnect2 instead.");
             ^~~~~~~~~~~~~
cc1plus: some warnings being treated as errors
make[2]: *** [libkcups/CMakeFiles/kcupslib.dir/build.make:93: libkcups/CMakeFiles/kcupslib.dir/KIppRequest.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:252: libkcups/CMakeFiles/kcupslib.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/igi08qvj4rlgif65fvkkpyyvii378bvc-print-manager-19.08.2.drv' failed with exit code 2
```

**To Reproduce**
https://hydra.nixos.org/build/105739283

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73334
