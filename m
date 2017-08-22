From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: Pass --build --host on non-arm
Date: Tue, 22 Aug 2017 05:18:57 +0000
Message-ID: <28374.c323921752@nixpkgs.nixlore.dev>
In-Reply-To: <28374@nixpkgs.nixlore.dev>
References: <28374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28374#issuecomment-323921752
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  the general case which is cross compilation.

In a theoretical sense, yes. In a practical sense, the way upstream developers write, test & debug their software is `./configure; make` with no cross-compilation in sight. Similarly, that is the way how major distributions compile and package their software. Cross-compilation is way off that happy path.

Once off that path, what follows is things like 10-year-old copypasted autoconf checks that try to compile & run code bombing out with `configure: error: cannot determine whether foo is bar when cross compiling`. Custom-written build systems that just have a hardcoded call to `gcc`; well that's going to be "fun" rewriting all the makefiles.  Build systems that compile C code at build time with `$CC` and expect to be able to run it for generating some new sources or whatever; well that's `Exec format error` for someone to fix.

Sure, some projects like Buildroot or Yocto do manage to cross-compile things using upstream build systems (unlike projects like Android that completely rewrite build systems of the things they're packaging). The thing is, even quite popular and core stuff needs patches to actually cross compile successfully. E.g. for Python3 in Buildroot they carry around 5 patches to fix cross compilation issues. Even worse cases seem to be Perl where they pull from an entire fork to have cross compilation work. (https://github.com/arsv/perl-cross/).

I certainly agree that #21471 and #28325 would help a lot with cross compilation. However the implications of those are (IMHO) massive and need to be discussed in https://github.com/NixOS/rfcs with the whole community. E.g. would the Perl and Python maintainers in nixpkgs now be obligated to find/develop aforementioned patches to support cross compilation? Do we have enough people who have the knowledge to debug cross compilation problems such that they actually get fixed (i.e. not having people do things like just start putting everything into `nativeBuildInputs` or setting `configurePlatforms = []` since "that makes things work again")?

> That's true, but the dealing with the breakage of changing these core packages is a one-time cost, but the resulting easier maintenance is ongoing.

Personally, I disagree here. IMO, some of the proposed changes make the build environment provided by nixpkgs diverge from what other distros provide, taking us away from the path most tested. That is, there would be a permanently increased chance of running into some problems that wouldn't have happened in a more "normal" environment.
