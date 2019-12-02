From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest-libre: remove due lack of maintenance
Date: Mon, 02 Dec 2019 23:11:53 +0000
Message-ID: <74726.c560856379@nixpkgs.nixlore.dev>
In-Reply-To: <74726@nixpkgs.nixlore.dev>
References: <74726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74726#issuecomment-560856379
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream linux-libre is generally able to build latest kernels within
hours of them being released, so I don't think there's any reason we
shouldn't be able to provide a latest package.

I had hoped that the comment I added in all-packages.nix below the
linuxPackages-* declarations would encourage people to keep linux-libre
up to date, but it looks like that hasn't been happening.

I'd be sad to see this package go -- it's very useful to have latest
versions of kernels available when trying to work out whether hardware
isn't working because it isn't supported by linux-libre, or just isn't
in the LTS kernel yet.  Having the package for this sort of thing
remains useful even if it isn't used day-to-day.

I do notice that there is no updateScript for the linux-libre deblobbing
scripts, though, so I propose that we add one of those and see if
auto-updating helps the situation.  I suspect it will.
