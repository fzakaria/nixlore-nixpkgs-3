From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Sun, 29 May 2016 12:48:05 +0000
Message-ID: <14664.c222358867@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-222358867
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've finally gotten working cross builds on the master branch. The weirdest bit was that something was breaking libc_nonshared.a and libpthread_nonshared.a in the glibc.crossDrv install or fixup phase, rewriting the object headers of a single object file in each, resulting in "incompatible object type" errors later down the line when trying to link against the glibc.crossDrv. I'm still not sure what exact line was doing this. Right now I've just got a hack in place to copy over these libs again in postFixup. Once I figure out what exactly is the problem, I'll submit a PR to get at least armv5/7 cross building working again. Mingw32/64 still have issues rooted in the closure-size changes.

Specifically, the machine type given by `file elf-init.oS` (extracted from libc_nonshared.a) was returning `ARM` before the installPhase, then `no machine` after it. The other .oS in the lib are unaffected. Does anyone know what could be the cause of this? I checked the commit histories and see to obvious candidates for a regression; all I know is that this was not a problem pre-closure-size merge.
