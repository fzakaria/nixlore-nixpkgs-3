From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: escape sequences displayed verbatim in man ("xterm" terminfo is used)
Date: Thu, 10 Mar 2016 15:44:54 +0000
Message-ID: <7269.c194914197@nixpkgs.nixlore.dev>
In-Reply-To: <7269@nixpkgs.nixlore.dev>
References: <7269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7269#issuecomment-194914197
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing `man_db` instead of `man` solves the escaping issues if PAGER is unset.

I suppose that we are using `man` by default because it's much smaller (228K vs 2.2M), it would be good to get a confirmation on that. The biggest difference is that man-db includes translated versions of the pages, we could strip them out and gain 1M back.

`man` is hosted at  http://primates.ximian.com/~flucifredi/man/ and hasn't seen any development lately. I can't reach the website at the moment.

`man-db` is hosted at http://man-db.nongnu.org/ and used by all the big distros (Arch, Debian, Gentoo, Fedora, ...).

Based on that I would recommend to remove the `man` package and use `man_db`. Then we can remove the PAGER environment variable (which is no set in any other distro I know of).
