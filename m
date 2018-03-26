From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: replace glibc-2.27 patch w/upstream variant
Date: Mon, 26 Mar 2018 20:09:47 +0000
Message-ID: <37888.c376295331@nixpkgs.nixlore.dev>
In-Reply-To: <37888@nixpkgs.nixlore.dev>
References: <37888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37888#issuecomment-376295331
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe just upgrade the package instead?

I tried that first but had problems making it work (4.15.1) regardless of libc.  Note there are newer gentoo patches to use but even so.

Here's about where I left that effort, if anyone wants to revisit it in the future: https://github.com/dtzWill/nixpkgs/releases/tag/xfsprogs-4.15.1-wip

It fails trying to--I guess-- find Makefile rules for `LDFLAGS`-esque things like `-lrt` or `-lunistring`.  Not sure what's going on there.

While visiting this I'll note other folks seem to build with `DEBUG=-NDEBUG` which we may wish to do as well, but I was only going to explore that after the update worked.... :).
