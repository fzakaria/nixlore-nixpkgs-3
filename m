From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] added flags/switches necessary to get openblas to compile on osx
Date: Tue, 19 May 2015 15:41:56 +0000
Message-ID: <7899.c103558072@nixpkgs.nixlore.dev>
In-Reply-To: <7899@nixpkgs.nixlore.dev>
References: <7899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7899#issuecomment-103558072
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nm -P .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o ../libsupc++/.libs/libsupc++convenience.a ../src/c++98/.libs/libc++98convenience.a ../src/c++11/.libs/libc++11convenience.a|Can't exec "c++filt": No such file or directory at /nix/store/xbbhh106s22rwrchpshkki9j9ah7qbw9-perl-5.20.2/lib/perl5/5.20.2/IPC/Open3.pm line 280.
warning: nm: no name list
warning: nm: no name list
warning: nm: no name list
open2: exec of c++filt -_ failed at /private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/gcc-4.8.4/libstdc++-v3/scripts/make_exports.pl line 95.
Makefile:889: recipe for target 'libstdc++-symbols.explist' failed
make[6]: *** [libstdc++-symbols.explist] Error 1
make[6]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3/src'
Makefile:575: recipe for target 'all-recursive' failed
make[5]: *** [all-recursive] Error 1
make[5]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3/src'
Makefile:480: recipe for target 'all-recursive' failed
make[4]: *** [all-recursive] Error 1
make[4]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3'
Makefile:386: recipe for target 'all' failed
make[3]: *** [all] Error 2
make[3]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3'
Makefile:11495: recipe for target 'all-stage1-target-libstdc++-v3' failed
make[2]: *** [all-stage1-target-libstdc++-v3] Error 2
make[2]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build'
Makefile:18418: recipe for target 'stage1-bubble' failed
make[1]: *** [stage1-bubble] Error 2
make[1]: Leaving directory '/private/var/folders/pb/tjgx9w511hjdbh9pld3pf1hr0000gn/T/nix-build-gfortran-4.8.4.drv-0/build'
Makefile:18706: recipe for target 'bootstrap' failed
make: *** [bootstrap] Error 2
builder for ‘/nix/store/5qiysl11y0hl38g7i0p9k56gkyddqcd5-gfortran-4.8.4.drv’ failed with exit code 2
```

This commit does work for me on pure-darwin, just not here.
