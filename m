From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Mon, 23 Feb 2015 21:35:08 +0000
Message-ID: <6539.c75639218@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-75639218
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: +1.

One complication though: What to do when packaging a git version _in addition to the relased version_? (I'm not particularly fond of this, but some people seem to want git snapshots into nixpkgs tree. So it may be nice to have a standard to adhere to.)

I suggest that the corresponding git snapshot of `pkgname-X.Y` would be named `pkgname-git-X.Y-COMMITS_SINCE_RELEASE`. Basically similar to what "git describe" gives you in a properly tagged tree. (I'm a bit uncertain about whether to use the "-git" suffix in this case, but that's mostly irrelevant.)

Reasoning: it is cumbersome to compare version and date (need to do manual lookup for when the version was released); so we better make it obvious how the two packages relate to each other.
