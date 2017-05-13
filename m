From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qt5.qtbase` build failure on darwin
Date: Sat, 13 May 2017 09:54:44 +0000
Message-ID: <25723.c301237945@nixpkgs.nixlore.dev>
In-Reply-To: <25723@nixpkgs.nixlore.dev>
References: <25723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25723#issuecomment-301237945
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very enlightening article on this topic by John Wakely of gcc/stdlibc++ fame:
https://developers.redhat.com/blog/2016/02/29/why-cstdlib-is-more-complicated-than-you-might-think/

Our issue research should concentrate on the libc++ conformance status with the stuff described in the above article in terms of code including `<cxxx>` and `<xxxx.h>` headers. Maybe qt5 5.6/5.8 is not ready to use the latest llvm 4.0 libc++.

...and of course we should be 100% sure, that we include `-stdlib=libc++` when we build qt. 😄

In summary, we should check if our packages can use `math.h` as a total replacement for `cmath.h` by including our current default libc++. If not, we either have to provide workarounds to older libc++.
