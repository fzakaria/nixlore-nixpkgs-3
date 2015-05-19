From: "gwhowell" <gwhowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python switch from gcc to cc cause distutils to fail compilation of C code
Date: Tue, 19 May 2015 13:09:07 +0000
Message-ID: <5655.c103479045@nixpkgs.nixlore.dev>
In-Reply-To: <5655@nixpkgs.nixlore.dev>
References: <5655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5655#issuecomment-103479045
X-GitHub-Login: gwhowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python build finished, but the necessary bits to build these modules were not found:
_sqlite3           _ssl               bsddb185
bz2                dl                 imageop
sunaudiodev
To find the necessary bits, look in setup.py in detect_modules() for the module's name.

Failed to build these modules:
_tkinter

After playing with it a while, the first list of uncompiled modules is a failure of the configure script.  Even if the needed libraries are in default locations, the configure script does not check for them
(apparently python guys are not good at autoconf).  I got the extra modules to work by editing the Makefile by hand, verifying myself where the needed libaries were,  making sure they are were in the correct paths.  The Makefile edit consisted of adding lines similar to lines in the Makefile for modules that did compile.  Of course the Makefile will be wiped out when you run configure again. 

The second line (here _tkinter) of uncompiled modules could be fixed by editing setup.py.  A trick was to be sure that when python checked internally, that it could find the libraries required for the module
(need to reset LD_LIBRARY_PATH for example).

This was for 2.7.9.  Perhaps compiling it is not of much current interest to python developers ("let them them grab the binaries" to paraphrase Marie Antoinette).
