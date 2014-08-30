From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-wrapper: fix wrapped argv[0] without sed (maybe^_^)
Date: Sat, 30 Aug 2014 08:44:30 +0000
Message-ID: <3407.c53952800@nixpkgs.nixlore.dev>
In-Reply-To: <3407@nixpkgs.nixlore.dev>
References: <3407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3407#issuecomment-53952800
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me (urlwatch #3401), but I don't know if anyone else has tested it.

As far as I can tell, the only concern with this patch would be the wrapper directories below `bin/`, which may violate the requirements of the [Filesystem Hierarchy Standard](http://www.pathname.com/fhs/pub/fhs-2.3.html#BINESSENTIALUSERCOMMANDBINARIES): _There must be no subdirectories in /bin._
