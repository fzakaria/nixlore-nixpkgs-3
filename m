From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Wed, 25 Feb 2015 18:59:28 +0000
Message-ID: <6539.c76030812@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-76030812
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jagajaga I appreciate the need for dates and prefixes. I'm not suggesting that we don't use them. On the contrary I think it's a good idea to use them.

My point is, rather than using `git` as a prefix for sources using git as their version control, `svn` for subversion etc, why not use something generic and descriptive like `${upcomingVersion}pre-${date}`. For example if the I wanted to snapshot the kernel today I would use something like `4.0pre-20140225`. If we wanted to make sure that this is just our own version not upstream's then we could use something like `nixpre` instead of just `pre`. The previous example will then become `4.0nixpre-20140225`.

The advantage with a generic prefix is that the source can change version control systems (or wherever they come from) without having to change our version in the nix packages tree but still keeping the semantic meaning of that version.

If we have this convention in place (which is what we are trying to achieve anyway) then we should always know for sure that what follows `nixpre-` is a date. Otherwise it should be treated as a bug in packaging.
