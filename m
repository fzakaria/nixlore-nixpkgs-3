From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] singular: run autoreconfHook
Date: Thu, 08 Feb 2018 05:10:39 +0000
Message-ID: <34724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34724
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
I was trying to install sage on nixos-unstable but the current singular package complains if you use a different version of automake:
```
aclocal.m4:70: AM_PROG_AR is expanded from...
configure.ac:25: the top level
configure.ac:23: error: version mismatch.  This is Automake 1.15.1,
configure.ac:23: but the definition used by this AM_INIT_AUTOMAKE
configure.ac:23: comes from Automake 1.15.  You should recreate
configure.ac:23: aclocal.m4 with aclocal and run automake again.
WARNING: 'automake-1.15' is probably too old.
         You should only need it if you modified 'Makefile.am' or
         'configure.ac' or m4 files included by 'configure.ac'.
         The 'automake' program is part of the GNU Automake package:
         <http://www.gnu.org/software/automake>
         It also requires GNU Autoconf, GNU m4 and Perl in order to run:
         <http://www.gnu.org/software/autoconf>
         <http://www.gnu.org/software/m4/>
         <http://www.perl.org/>
```
run autoreconfHook allows for more flexibility.

Using it ends up with this problem currently.
```
prompt> nix-build -A singular ~/nixpkgs                                                                             
these derivations will be built:
  /nix/store/x25q7qjygyyl02w1p7lz3agp52m98c4x-singular-3-1-7.drv
building path(s) ‘/nix/store/vjsfmv8a7a2xfa2dfmlnl94lcqnwiv4i-singular-3-1-7’
unpacking sources
unpacking source archive /nix/store/rafrq97i4wmpnks005jb1dnsifhrjk8s-Singular-3-1-7.tar.gz
source root is Singular-3-1-7
setting SOURCE_DATE_EPOCH to timestamp 1407340755 of file Singular-3-1-7/warn_not_found.sh
patching sources
autoreconfPhase
autoreconf: Entering directory `.'
autoreconf: configure.in: not using Gettext
autoreconf: running: aclocal --force 
aclocal: warning: autoconf input should be named 'configure.ac', not 'configure.in'
configure.in:425: error: m4_defn: undefined macro: _AC_LANG
../../lib/autoconf/lang.m4:107: AC_LANG_POP is expanded from...
../../lib/autoconf/lang.m4:134: AC_LANG_RESTORE is expanded from...
configure.in:425: the top level
```
Should I propose to rename the file upstream @raskin ?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34724
base-commit: 5cb20780157c40d8ae6e4a63bf5cb8835e2eb094
