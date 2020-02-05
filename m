From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lispPackages sourced with lispPackages.clwrapper fail to load
Date: Wed, 05 Feb 2020 00:29:30 +0000
Message-ID: <79245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79245
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Any and all lispPackages packages that use `lispPackages.clwrapper`
fail to execute - reporting this error:
```
  Couldn't load
  "/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl":
  file does not exist.
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run (for example) `nix-shell --pure -p lispPackages.alexandria`
2. Observe the failure

**Expected behavior**
A shell should open with `lispPackages.alexandria` available in sbcl.

**Additional context**
Output of `nix-shell --pure -p lispPackages.alexandria`:
```
these derivations will be built:
  /nix/store/5cw2d573xclab2sh3lkwci69x8m5ii0l-lisp-alexandria-20190710-git.drv
building '/nix/store/5cw2d573xclab2sh3lkwci69x8m5ii0l-lisp-alexandria-20190710-git.drv'...
mkdir: cannot create directory '/homeless-shelter': Permission denied
unpacking sources
unpacking source archive /nix/store/n62by6j8nq9sm9ri3gfdn3zlb3ag95qq-alexandria-20190710-git.tgz
source root is alexandria-20190710-git
setting SOURCE_DATE_EPOCH to timestamp 1559121782 of file alexandria-20190710-git/types.lisp
patching sources
configuring
no configure script, doing nothing
installing
cp: cannot stat 'LICENSE': No such file or directory
cp: cannot stat 'COPYING': No such file or directory
cp: cannot stat 'README.html': No such file or directory
cp: cannot stat 'README.md': No such file or directory
cp: cannot stat 'readme.html': No such file or directory
/alexandria.asd /nix/store/33hvfvnmpairl4brcpfi7ksf7ld3myyd-lisp-alexandria-20190710-git/lib/common-lisp/alexandria/alexandria-tests.asd 106 ndria-tests.asd
/alexandria.asd /nix/store/33hvfvnmpairl4brcpfi7ksf7ld3myyd-lisp-alexandria-20190710-git/lib/common-lisp/alexandria/alexandria.asd 100 /alexandria.asd
/nix/store/33hvfvnmpairl4brcpfi7ksf7ld3myyd-lisp-alexandria-20190710-git/bin/alexandria-lisp-launcher.sh: line 3: test: too many arguments
This is SBCL 2.0.1.nixos, an implementation of ANSI Common Lisp.
More information about SBCL is available at <http://www.sbcl.org/>.

SBCL is free software, provided as is, with absolutely no warranty.
It is mostly in the public domain; some portions are provided under
BSD-style licenses.  See the CREDITS and COPYING files in the
distribution for more information.
Unhandled SB-INT:SIMPLE-FILE-ERROR in thread #<SB-THREAD:THREAD "main thread" RUNNING
                                                {1000510083}>:

Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {1000510083}>
0: (SB-DEBUG::DEBUGGER-DISABLED-HOOK #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {100156D5F3}> #<unused argument> :QUIT T)
1: (SB-DEBUG::RUN-HOOK *INVOKE-DEBUGGER-HOOK* #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {100156D5F3}>)
2: (INVOKE-DEBUGGER #<SB-INT:SIMPLE-FILE-ERROR "~@<Couldn't load ~S: file does not exist.~@:>" {100156D5F3}>)
3: (ERROR SB-INT:SIMPLE-FILE-ERROR :PATHNAME "/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl" :FORMAT-CONTROL "~@<Couldn't load ~S: file does not exist.~@:>" :FORMAT-ARGUMENTS ("/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl"))
4: (LOAD "/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl" :VERBOSE NIL :PRINT NIL :IF-DOES-NOT-EXIST T :EXTERNAL-FORMAT :DEFAULT)
5: (SB-INT:SIMPLE-EVAL-IN-LEXENV (LOAD "/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl") #<NULL-LEXENV>)
6: (EVAL (LOAD "/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl"))
7: (SB-IMPL::PROCESS-EVAL/LOAD-OPTIONS ((:EVAL . "(load \"/nix/store/bhpzqlgwf2rxz6d54p9ddjkf98z1i9a9-cl-wrapper-script/lib/common-lisp/asdf/build/asdf.fasl\")") (:EVAL . #<(SIMPLE-ARRAY CHARACTER (273))
  (progn
    (setf asdf:*source-registry-parameter*
      '(:source-registry
        (:tree "/nix/store/33hvfvnmpairl4brcpfi7ksf7ld3myyd-lisp-alexandria-20190710-git/lib/common-lisp/alexandria")
    ... {100153047F}>) (:EVAL . #<(SIMPLE-ARRAY CHARACTER (216)) (progn
      (asdf:compile-system :alexandria)
(asdf:load-system :alexandria)
(asdf:operate (quote asdf::compile-bundle-op) :alexandria)
(ignore-errors (asdf:operate (quote asdf::deploy-asd-op) :alexa... {100153090F}>) (:EVAL . "(quit)") (:QUIT)))
8: (SB-IMPL::TOPLEVEL-INIT)
9: ((FLET SB-UNIX::BODY :IN SAVE-LISP-AND-DIE))
10: ((FLET "WITHOUT-INTERRUPTS-BODY-7" :IN SAVE-LISP-AND-DIE))
11: ((LABELS SB-IMPL::RESTART-LISP :IN SAVE-LISP-AND-DIE))

unhandled condition in --disable-debugger mode, quitting
builder for '/nix/store/5cw2d573xclab2sh3lkwci69x8m5ii0l-lisp-alexandria-20190710-git.drv' failed with exit code 1
error: build of '/nix/store/5cw2d573xclab2sh3lkwci69x8m5ii0l-lisp-alexandria-20190710-git.drv' failed
```
**Metadata**
 - system: `"x86_64-linux"`

 - host os: `Linux 5.4.17, NixOS, 19.09.2008.ea553d8c67c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.2008.ea553d8c67c, nixos-hardware"`
 - channels(tlater): `"home-manager, nixpkgs-20.03pre211462.0c960262d15, nixos-19.09-19.09.1019.c5aabb0d603"`
 - nixpkgs: `/home/tlater/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79245
