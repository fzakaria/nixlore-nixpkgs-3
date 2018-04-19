From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] musl-utils: init, group various utilities sometimes needed
Date: Thu, 19 Apr 2018 23:34:46 +0000
Message-ID: <39176.c382913093@nixpkgs.nixlore.dev>
In-Reply-To: <39176@nixpkgs.nixlore.dev>
References: <39176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39176#issuecomment-382913093
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when "iconv" should be provided by libiconv (which it does for Glibc and libSystem stdenvs

Erm AFAICT `libiconv` is just a single header on glibc? The `iconv` utility is provided by `libc.bin` -- I'm good either requiring `libc.bin` contain the `iconv` utility if that's preferred to expecting it to be provided by a `libiconv` top-level or something.  Slight preference towards separating things but I think working nicely across environments is the most important goal :).

> Importantly, I don't really like relying on Alpine Linux's sources

Okay, especially for bits derived from NetBSD it does make sense to get them from the "source"! :)

FWIW according to the comment header, `iconv.c` was originally written by musl's sole author and maintainer--although I'm not sure where it came from exactly.

> any reason we can't just have Musl use "libiconvReal"?

We can, although it's rather heavy-weight and IIRC there's a prevalent bug with many bundled autotools macros or something, that I was hoping to skirt around (idea being maybe in X years the problem will go away when folks update their bundled copies :P).  Or it was something like that? I can dig that up if you'd like, sorry I don't have a precise recollection of this.  I did try this for docbook2x only, and it at least was able to build :).

Regardless, whatever provides `iconv` should probably be added as a `nativeBuildInput` on all platforms in docbook2x I think? Or require that stdenv's make it available or something?

----

Thanks for the response, sounds like maybe this was a bit ill-considered in the big picture :). 
Especially with your effforts re:unixtools and such, which feels nicer.

I'll poke at things some more and get back to you/this!

Sorry for not being more active re:your netbsd tools preview, I'm very excited about it just been rather hectic lately :).
