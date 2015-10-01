From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.v8_3_16_14 fails to build on OSX (Mavricks) because GCC fails to build.
Date: Thu, 01 Oct 2015 17:01:56 +0000
Message-ID: <10168.c144787114@nixpkgs.nixlore.dev>
In-Reply-To: <10168@nixpkgs.nixlore.dev>
References: <10168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10168#issuecomment-144787114
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be built with clang / llvm and then used by Ruby v8? We could just
switch to that instead since the only problem here is that gcc4.9 and
gcc5.0 are not compatible.

On Thu, Oct 1, 2015, 09:21 Josiah notifications@github.com wrote:

> perl /private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/gcc-4.8.5/libstdc++-v3/scripts/make_exports.pl \
>   libstdc++-symbols.ver \
>   .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o \
>  `echo  ../libsupc++/libsupc++convenience.la ../src/c++98/libc++98convenience.la ../src/c++11/libc++11convenience.la | \
>     sed 's,/\([^/.]*\)\.la,/.libs/\1.a,g'` \
> 
> > libstdc++-symbols.explist || (rm -f libstdc++-symbols.explist ; exit 1)
> > nm -P .libs/compatibility.o .libs/compatibility-debug_list.o .libs/compatibility-debug_list-2.o .libs/compatibility-c++0x.o .libs/compatibility-atomic-c++0x.o .libs/compatibility-thread-c++0x.o .libs/compatibility-chrono.o ../libsupc++/.libs/libsupc++convenience.a ../src/c++98/.libs/libc++98convenience.a ../src/c++11/.libs/libc++11convenience.a|Can't exec "c++filt": No such file or directory at /nix/store/j1m7nfimrf22fhvdv0yrsl0rildifnfv-perl-5.20.2/lib/perl5/5.20.2/IPC/Open3.pm line 280.
> > open2: exec of c++filt -_ failed at /private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/gcc-4.8.5/libstdc++-v3/scripts/make_exports.pl line 95.
> > warning: nm: no name list
> > warning: nm: no name list
> > Makefile:889: recipe for target 'libstdc++-symbols.explist' failed
> > make[6]: **\* [libstdc++-symbols.explist] Error 1
> > make[6]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3/src'
> > Makefile:575: recipe for target 'all-recursive' failed
> > make[5]: **\* [all-recursive] Error 1
> > make[5]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3/src'
> > Makefile:480: recipe for target 'all-recursive' failed
> > make[4]: **\* [all-recursive] Error 1
> > make[4]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3'
> > Makefile:386: recipe for target 'all' failed
> > make[3]: **\* [all] Error 2
> > make[3]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build/x86_64-apple-darwin13.4.0/libstdc++-v3'
> > Makefile:11495: recipe for target 'all-stage1-target-libstdc++-v3' failed
> > make[2]: **\* [all-stage1-target-libstdc++-v3] Error 2
> > make[2]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build'
> > Makefile:18071: recipe for target 'stage1-bubble' failed
> > make[1]: **\* [stage1-bubble] Error 2
> > make[1]: Leaving directory '/private/var/folders/wb/fw9f65d55vg6sl7y48lhhn_r0000gp/T/nix-build-gcc-4.8.5.drv-0/build'
> > Makefile:18359: recipe for target 'bootstrap' failed
> > make: **\* [bootstrap] Error 2
> > builder for ‘/nix/store/f9xrc18qx1fgik5vz3lgndbjynca8xac-gcc-4.8.5.drv’ failed with exit code 2
> > cannot build derivation ‘/nix/store/7vpzm5sbrhm54wm0ap3394yzfi2bhnxi-gcc-wrapper-4.8.5.drv’: 1 dependencies couldn't be built
> > cannot build derivation ‘/nix/store/1vmrqnnywvm8xsa4wcb93a5hd55zpmkf-stdenv-darwin-boot-3.drv’: 1 dependencies couldn't be built
> > cannot build derivation ‘/nix/store/cbvamw1mf15qydvz6i6i8dpng0p4g5ib-v8-3.16.14.11.drv’: 1 dependencies couldn't be built
> > error: build of ‘/nix/store/cbvamw1mf15qydvz6i6i8dpng0p4g5ib-v8-3.16.14.11.drv’ failed
> 
> Root cause is issue #6148 https://github.com/NixOS/nixpkgs/issues/6148
> , it appears.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/10168.
