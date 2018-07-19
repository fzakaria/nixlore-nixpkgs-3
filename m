From: "victorshoup" <victorshoup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Thu, 19 Jul 2018 23:52:30 +0000
Message-ID: <43679.c406447954@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406447954
X-GitHub-Login: victorshoup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. You'll have to send me more details.

What's the drv file you sent me? I don't know what a drv file is.

That said, I really doubt this is an ntl issue. First, ntl itself does use a few inline asm instructions, but these are very, very old instruction types and have not changed in many years. So that means something is configured wrong in the compiler or in some of the libraries that ntl uses. For example, perhaps the problem is with gmp.

Anyway, send me detailed logs. You could also try running the test program that crashes in gdb and backtrace. That's probably the quickest way to figure out what's going on.

> On Jul 19, 2018, at 5:51 PM, Timo Kaufmann <notifications@github.com> wrote:
>
> > So I imagine the problem is the following.
> > By default, NTL compiles with -march=native, so it will generate instructions
> > that may only be valid for the machine on which it is compiled.
> >
> > You may have to configure with NATIVE=off to make the binary
> > work across different x86 architectures.
>
> I am using `NATIVE=off` (see the list of configure flags in my last post) and the tests are running on the same machine as the build. So I don't think that is the issue.
>
> > While that should work, you should note that many users who use these
> > binaries will be using very suboptimal builds.
> >
> > I *strongly* encourage you to provide and encourage users to build NTL from source,
> > especially if they want truly high performance.
>
> I do offer a `tune` option that will do that (and build from source). *Encouraging* to build from source kind of goes against the point of a package manager however (except if you are gentoo). And using tuning / non-native by default is especially against the point of nix (which tries to be reproducible).
>
> But the option is there for people who need it.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
