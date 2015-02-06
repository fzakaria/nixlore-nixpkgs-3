From: "jasom" <jasom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sbcl as installed cannot dynamically load libraries without modifying environment
Date: Fri, 06 Feb 2015 18:22:39 +0000
Message-ID: <6206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6206
X-GitHub-Login: jasom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My expectation with sbcl is that if I have installed a dynamically loadable shared object through nix, I can load it.  However...
```
This is SBCL 1.2.7.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
* (sb-alien:load-shared-object "libssl.so")

debugger invoked on a SIMPLE-ERROR in thread
#<THREAD "main thread" RUNNING {10030C69A3}>:
  Error opening shared object "libssl.so":
  libssl.so: cannot open shared object file: No such file or directory.

Type HELP for debugger help, or (SB-EXT:EXIT) to exit from SBCL.

restarts (invokable by number or by possibly-abbreviated name):
  0: [ABORT] Exit debugger, returning to top level.

(SB-SYS:DLOPEN-OR-LOSE #S(SB-ALIEN::SHARED-OBJECT :PATHNAME #P"libssl.so" :NAMESTRING "libssl.so" :HANDLE NIL :DONT-SAVE NIL))
0] 
```
I notice that the RPATH is set in the sbcl ELF:
```
0x000000000000000f (RPATH)              Library rpath: [/nix/store/nrxyygy0wqski1klq0305d3h523k41ps-glibc-2.20/lib]
```
Setting LD_LIBRARY_PATH to $HOME/.nix-profile/lib/ does fix the problem, but it seems odd that I need to do this; if Nix prefers it to be set in the environment, then the nix profile ought to set it, and if Nix prefers it to be set in the RPATH, (or RUNPATH if we want to be able to override it) that should be set as part of the process for building sbcl.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6206
