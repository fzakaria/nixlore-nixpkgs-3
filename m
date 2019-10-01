From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcerf: 1.5 -> 1.13
Date: Tue, 01 Oct 2019 15:18:37 +0000
Message-ID: <69218.r295683173@nixpkgs.nixlore.dev>
In-Reply-To: <69218@nixpkgs.nixlore.dev>
References: <69218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69218#pullrequestreview-295683173
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

generally the "v" prefix is left off in nixpkgs when specifying the version of the package, as it already is in a context that it's understood to be the version.

Also, I seem to get a build error now:
```
In file included from /build/cef_binary_3.3497.1833.g13f506f_linux64/libcef_dll/ctocpp/browser_ctocpp.h:28,
                 from /build/cef_binary_3.3497.1833.g13f506f_linux64/libcef_dll/cpptoc/display_handler_cpptoc.cc:16:
/build/cef_binary_3.3497.1833.g13f506f_linux64/libcef_dll/ctocpp/ctocpp_ref_counted.h:77:27: error: 'cfi-icall' attribute directive ignored [-Werror=attributes]
   void UnderlyingAddRef() const {
                           ^~~~~
/build/cef_binary_3.3497.1833.g13f506f_linux64/libcef_dll/ctocpp/ctocpp_ref_counted.h:85:28: error: 'cfi-icall' attribute directive ignored [-Werror=attributes]
   bool UnderlyingRelease() const {
                            ^~~~~
/build/cef_binary_3.3497.1833.g13f506f_linux64/libcef_dll/ctocpp/ctocpp_ref_counted.h:94:30: error: 'cfi-icall' attribute directive ignored [-Werror=attributes]
   bool UnderlyingHasOneRef() const {
                              ^~~~~
cc1plus: all warnings being treated as errors
make[3]: *** [libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/build.make:362: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/cpptoc/display_handler_cpptoc.cc.o] Error 1
make[2]: *** [CMakeFiles/Makefile2:106: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:113: libcef_dll_wrapper/CMakeFiles/libcef_dll_wrapper.dir/rule] Error 2
make: *** [Makefile:118: libcef_dll_wrapper] Error 2
builder for '/nix/store/s6yhkwy7d5hp57iq38sbgyk4620wl3hy-cef-binary-3.3497.1833.g13f506f.drv' failed with exit code 2
error: build of '/nix/store/s6yhkwy7d5hp57iq38sbgyk4620wl3hy-cef-binary-3.3497.1833.g13f506f.drv' failed
```
