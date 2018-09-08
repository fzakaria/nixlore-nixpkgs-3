From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchwork: Init at 3.10.1
Date: Sat, 08 Sep 2018 01:30:16 +0000
Message-ID: <46062.c419602936@nixpkgs.nixlore.dev>
In-Reply-To: <46062@nixpkgs.nixlore.dev>
References: <46062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46062#issuecomment-419602936
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, while this is isn't the first AppImage that got contributed in nixpkgs, and definitely not the first binary build of a project, it is **always preferred** to get a source build going instead of going from a binary build.

Binary builds are generally used when

 * No sources are available (obviously).
 * The binaries have technical merits over a source build (partially open source software, of validated software where source builds differ.)
 * The build system is a mess hampering build from happening (e.g. some Java apps).

I haven't looked closely, but it [looks like the README has build instructions](https://github.com/ssbc/patchwork/blob/master/README.md).

One could also look at how other distributions (and unix-likes) package theirs:

 * https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=ssb-patchwork
 
(Uh, looks like only archlinux has a package. Let's make a second good example of a source-built one!)

I'm not 100% against using AppImages for nixpkgs, but this is probably a discussion better held elsewhere than in a contributions for a specific package. If another contributor feels it's good to merge this (once the misc. cleanups are applied) I won't hold it against them, but as this *looks* like it could be compiled from source, I strongly lobby for source compilation instead of using the binary build.
