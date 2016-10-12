From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Wed, 12 Oct 2016 16:53:47 +0000
Message-ID: <4998.c253271704@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-253271704
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, autogeneration would help as you have said (I wasn't arguing about that). It's just that it creates additional ad-hoc scripts and bullet points that administrator should follow. This also prevents user from just installing Nix via RPM or another package manager and using multi-user sandboxed setup without additional work that requires understanding of how Nix internals work. I'm working on improving that recently.

To give you more context: ideally the only thing that administrator herself needs to do from time to time is to update system Nix. This can be done by e.g. installing a package with the system package manager (well, it's not that easy now but I'm working on improving the situation and we are fairly close). Any other maintenance, including updates of repositories and local packages, can be done by users -- Nix model provides that for free.

However, now we introduce another step: the administrator needs to write a script for updating and pinning Bash in GC and either run it by herself from time to time or adding it to cron (which, I argue, is a thing one should never do on a server -- autoupdates are dangerous! However that's unrelated to this discussion). All that is just for this one impurity!

Of course rushing this issue to be fixed _somehow_ is not what I (or anyone of us) want; my point was that "doing nothing", like @edolstra suggested, has more negative consequences than was already shown here, so we may want to return to the discussion table.
