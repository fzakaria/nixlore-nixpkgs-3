From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 12 May 2020 04:15:42 +0000
Message-ID: <84072.rc423451620@nixpkgs.nixlore.dev>
In-Reply-To: <84072.rc412637286@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev> <84072.rc412637286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#discussion_r423451620
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch b/pkgs/development/interpreters/python/cpython/2.7/link-opt.patch
> @@ -0,0 +1,30 @@
> +Call the linker with -O1 -Bsymbolic-functions.
> +
> +Based on debian/patches/link-opt.diff in the Debian package `python3`.

Sure. Here's the patch on salsa (as of latest master):
https://salsa.debian.org/cpython-team/python3/-/blob/02735af38/debian/patches/link-opt.diff

This patch has exactly the same content -- the only change is in the surrounding context.

Similarly, within Debian, the patch's content has been unchanged (the only changes to the patch file have been to update the context and line numbers) since LDCXXSHARED was introduced to the upstream version of this code in Python 3.2 (and 2.7). Here's that patch as it appeared for `python3.2` in Debian 7 Wheezy, released in 2013:
https://sources.debian.org/src/python3.2/3.2.3-7/debian/patches/link-opt.diff/

And here it is from the `python2.4` in Debian 5 Lenny, released in 2009:
https://sources.debian.org/src/python2.4/2.4.6-1+lenny1/debian/patches/link-opt.dpatch/
That one already has the same content except for the absence of LDCXXSHARED.

I'll add into the patch files the Salsa link, and the clarification of "based on" to "has the same content".
