From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Tue, 10 Sep 2019 08:01:08 +0000
Message-ID: <68384.c529820734@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-529820734
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the commit e6878f36d895214ee53fad03393512617c11c495 (the latest change in `quicklisp-to-nix.nix`), I can build all already defined modules.
However, i'm now trying to add `cl-sqlite` and it fails with
```
/nix/store/36kx3y1mzdf1q3fv51mlyv454qnf15mi-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info --verbose  "cl-sqlite"
redefining QL-UTIL:WITHOUT-PROMPTING in DEFMACRO
redefining QL-IMPL::ERROR-UNIMPLEMENTED in DEFUN
redefining QL-IMPL::NEUTER-PACKAGE in DEFMACRO
redefining QL-IMPL::FEATURE-EXPRESSION-PASSES-P in DEFUN
redefining QL-IMPL::DEFINE-IMPLEMENTATION-PACKAGE in DEFMACRO
redefining QL-IMPL:DEFINTERFACE in DEFMACRO
redefining QL-IMPL:DEFIMPLEMENTATION in DEFMACRO
redefining QL-NETWORK:WITH-CONNECTION in DEFMACRO
redefining QL-HTTP::ACASE in DEFMACRO
redefining QL-CDB::WITH-OUTPUT-TO-CDB in DEFMACRO
redefining QL-DIST::DESTRUCTURE-LINE in DEFMACRO
redefining QL-DIST::CALL-FOR-EACH-LINE in DEFUN
redefining QL-DIST::FOR-EACH-LINE in DEFMACRO
redefining QL-DIST:WITH-CONSISTENT-DISTS in DEFMACRO
Missing client-info.sexp, using mock info
WARNING: Missing client-info.sexp, using mock info
quicklisp-to-nix-system-info 1.0.0
ASDF 3.3.3
Quicklisp 2017-03-06
Compiler SBCL 1.5.3.nixos
; Fetching #<URL "http://beta.quicklisp.org/dist/quicklisp/2019-07-11/systems.txt">
; 312.66KB
==================================================
320,162 bytes in 0.07 seconds (4597.91KB/sec)
Failed to extract system info. Details are below. Run with --debug and/or --verbose for more info.
There is no applicable method for the generic function
  #<STANDARD-GENERIC-FUNCTION QL-DIST:SYSTEM-FILE-NAME (1)>
when called with arguments
  (NIL).
See also:
  The ANSI Standard, Section 7.6.6
```
It's strange because `cl-sqlite` is part of the systems:
```
curl -s http://beta.quicklisp.org/dist/quicklisp/2019-07-11/systems.txt | grep cl-sqlite
cl-sqlite sqlite sqlite cffi iterate
```
