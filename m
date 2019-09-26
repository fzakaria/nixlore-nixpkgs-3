From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Thu, 26 Sep 2019 06:38:46 +0000
Message-ID: <68384.c535361804@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-535361804
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i tried (again) to generate lisp modules on master and it's still failing on `cffi`. I manually run the "quicklist-to-nix-system-info" script and here is its output:
```
/nix/store/rpc92bsnmcmsyy1gm2jy83iws4qv1g1j-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info --verbose cffi 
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
Compiler SBCL 1.5.6.nixos
; Fetching #<URL "http://beta.quicklisp.org/dist/quicklisp/2019-07-11/systems.txt">
; 312.66KB
==================================================
320,162 bytes in 0.05 seconds (5899.21KB/sec)
; Fetching #<URL "http://beta.quicklisp.org/dist/quicklisp/2019-07-11/releases.txt">
; 427.28KB
==================================================
437,532 bytes in 0.07 seconds (6017.99KB/sec)
Failed to extract system info. Details are below. Run with --debug and/or --verbose for more info.
0 is not a valid designator for a system or release
```
Any idea on this issue?
