From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminfo: symlink terminfo to /etc for ncurses
Date: Mon, 24 Jul 2017 05:29:15 +0000
Message-ID: <26897.c317323076@nixpkgs.nixlore.dev>
In-Reply-To: <26897@nixpkgs.nixlore.dev>
References: <26897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26897#issuecomment-317323076
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theoretically, $TERMINFO_DIRS allows people to install additional terminfo files in their own profile or in the system profile, but anybody still need that in 2017?

Yes. Many widely used terminals come with their own terminfo, and will not gracefully degrade in its absence. I have personally been repeatedly frustrated by this issue when using urxvt and termite, for example. See discussion in https://github.com/NixOS/nixpkgs/issues/19785.
