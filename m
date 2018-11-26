From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Mon, 26 Nov 2018 21:12:08 +0000
Message-ID: <41340.c441799537@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-441799537
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been researching this issue for the past few days, because I've been trying to get the LibreOffice package to build on Darwin, and it was hitting this issue too.

In both that case, and the termonad issue posted by @cdepillabout, the issue has been that the arguments passed to the linker by clang have been too long. This probably isn't something we can fix – I suspect the reason we're hitting it and discovering all these things is that the extra linker flags added by cc-wrapper are just enough to push the linker invocation over the edge.

I fixed the issue in LibreOffice [here](https://gerrit.libreoffice.org/#/c/64010/) (https://github.com/LibreOffice/core/commit/ab9d95e6073d84a0dbabf1a4e704b8468afe7bff) by using `-Wl,-filelist` to pass object files to link to the linker, through clang, as a file rather than an argument list. Here's an [example](https://bugzilla.mozilla.org/show_bug.cgi?id=837618) of it being fixed in Thunderbird when they independently ran into the same issue.

These fixes are specific to particular build systems, though, so if we want a proper solution, I agree that the thing to do is fix clang. There is a [bug](https://bugs.llvm.org/show_bug.cgi?id=15171) open in clang for this exact issue, and it seems to be generally accepted to be a good idea, but there hasn't been any activity on it for five years.
