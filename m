From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] varnish: Fix compile-time state dir.
Date: Sat, 13 Aug 2016 09:33:21 +0000
Message-ID: <17654.c239612161@nixpkgs.nixlore.dev>
In-Reply-To: <17654@nixpkgs.nixlore.dev>
References: <17654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17654#issuecomment-239612161
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#17508 might very well fix this, but I can't test it in my testbed right now because #17641 isn't merged.

In particular, I am concerned that without patching the configure-time flags and not just the build-time flags, we end up with an inconsistent path story which works for Varnish's own tools like `varnishhist` but not Varnish library users like `collectd`. I'd need to test to ensure that that works.
