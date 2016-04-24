From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Coro and Net::RabbitFoot does not build under Perl 5.22
Date: Sun, 24 Apr 2016 15:42:46 +0000
Message-ID: <14951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14951
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Coro package stopped building as of Perl 5.22 and it is unlikely it will be fixed in the future, see http://lists.schmorp.de/pipermail/anyevent/2015q2/000750.html for the Coro upstream maintainer's opinion. Basically, it suggests to either use an older Perl or use his port of Perl 5.22 called "Stableperl". I'd suggest removing the Coro and Net::RabbitFoot packages from Nixpkgs. @ocharles, you are marked as the maintainer of these two packages, do you still have a need for them?
### Steps to reproduce

On master run `nix-build '<nixpkgs>' perlPackages.NetRabbitFoot`. The build will fail on the Coro dependency:
```
…
/nix/store/72bpwv0lf1xyrysmz6bh4sldmynzdxq2-perl-5.22.1/bin/perl" "/nix/store/72bpwv0lf1xyrysmz6bh4sldmynzdxq2-perl-5.22.1/lib/perl5/5.22.1/ExtUtils/xsubpp"  -typemap "/nix/store/72bpwv0lf1xyrysmz6bh4sldmynzdxq2-perl-5.22.1/lib/perl5/5.22.1/ExtUtils/typemap" -typemap "typemap"  State.xs > State.xsc && mv State.xsc State.c
Warning: Aliases 'is_zombie' and 'is_destroyed' have identical values in State.xs, line 3669
cc -c   -D_REENTRANT -D_GNU_SOURCE -fwrapv -fno-strict-aliasing -pipe -fstack-protector-strong -I/no-such-path/include -D_LARGEFILE_SOURCE -D_FILE_OFFSET_BITS=64 -O2   -DVERSION=\"6.41\" -DXS_VERSION=\"6.41\" -fPIC "-I/nix/store/72bpwv0lf1xyrysmz6bh4sldmynzdxq2-perl-5.22.1/lib/perl5/5.22.1/x86_64-linux-thread-multi/CORE"  -DCORO_ASM -DCORO_STACKSIZE=16384 -DCORO_GUARDPAGES=4 -DCORO_JIT=1 State.c
State.xs: In function 'coro_derive_padlist':
State.xs:558:29: error: lvalue required as left operand of assignment
   PadlistNAMES (newpadlist) = (PADNAMELIST *)SvREFCNT_inc_NN (PadlistNAMES (padlist));
                             ^
State.xs: In function 'boot_Coro__State':
State.xs:3472:81: error: assignment of member 'svt_get' in read-only object
         orig_sigelem_get = PL_vtbl_sigelem.svt_get;   PL_vtbl_sigelem.svt_get   = coro_sigelem_get;
                                                                                 ^
State.xs:3473:81: error: assignment of member 'svt_set' in read-only object
         orig_sigelem_set = PL_vtbl_sigelem.svt_set;   PL_vtbl_sigelem.svt_set   = coro_sigelem_set;
                                                                                 ^
State.xs:3474:81: error: assignment of member 'svt_clear' in read-only object
         orig_sigelem_clr = PL_vtbl_sigelem.svt_clear; PL_vtbl_sigelem.svt_clear = coro_sigelem_clr;
                                                                                 ^
Makefile:405: recipe for target 'State.o' failed
make[1]: *** [State.o] Error 1
make[1]: Leaving directory '/tmp/nix-build-perl-Coro-6.41.drv-0/Coro-6.41/Coro'
…
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14951
