From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Wed, 17 Aug 2022 23:28:06 +0000
Message-ID: <5200.c1218644381@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-1218644381
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem here was that display managers don't source the login shell environment, a workaround has been applied in #185987.

We now source `~/.profile` in `xsessionWrapper`, but I think we'll eventually want to generalize this to load the actual login shell environment for the given `$SHELL`. The way we have it hard-coded right now is intended to emulate the login shell environment for sh - which is what we were partially already doing by sourcing `/etc/profile`.
