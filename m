From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notify-osd no longer builds
Date: Fri, 29 Apr 2016 19:44:29 +0000
Message-ID: <15074.c215859227@nixpkgs.nixlore.dev>
In-Reply-To: <15074@nixpkgs.nixlore.dev>
References: <15074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15074#issuecomment-215859227
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that autotools uses many more variables (by default) than pkgconfig exposes in most packages (bindir, sbindir, libdir, includedir)

When I came across this issue, I was thinking about submitting upstream patches to fix dbus-glib-1.pc to include the other used variables (mainly bindir)
Then fix notify-osd (and others) to query bindir instead of using $exec_prefix/bin which is a breaking change so it will be hard to convince upstream or at least make their configure script accept something like DBUS_BINDING_TOOL which we could automatically pass in when dbus-glib is a build input.

Setting exec_prefix to bindir will not fix all problems, because EPREFIX is used as a default for lib and libexec aswell.
So another package might assume libdir is EPREFIX/lib and consequently break.

Another thought I had was to base our splits on the structure that's exposed by it's pkgconfig file (maybe with the exception of documentation..?)
So here we would only set prefix and exec_prefix for configure and not the more detailed variables (bindir, etc.)
