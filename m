From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-db > man
Date: Sun, 13 Mar 2016 23:56:45 +0000
Message-ID: <13816.c196085553@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816#issuecomment-196085553
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I meant for non-nixos users. Right now man_db won't run any pager unless compiled with one or if PAGER is provided which is usually not the case in other distros. On the other hand you might argue that man_db is not really useful on other distros as they hopefully provide their own man implementation.

I'm going to abandon this work as man_db needs a lot more love to be functional. More than I initially thought. Some of it has been addressed in #9554 but there is more. Right now it will complain because /etc/man_db.conf doesn't exist but even when it's populated, the default mapping doesn't work on NixOS. I suppose it would also have to be tuned for other platforms if we want to support them.
