From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building util-linux-2.28 on a grsecurity kernel fails at chmod
Date: Sat, 06 Aug 2016 21:23:06 +0000
Message-ID: <17501.c238049428@nixpkgs.nixlore.dev>
In-Reply-To: <17501@nixpkgs.nixlore.dev>
References: <17501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17501#issuecomment-238049428
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that grsecurity has some opinion on `setuid` bits indeed. I guess, the question is, does this file really need `setuid` to be set? This seems to be the only build I am having trouble with, so I would guess no... but then `util-linux` seems somewhat unique, so I could believe it has unusual needs.

I'm trying to figure out if there's a `sysctl` or so that will allow me to relax this restriction, at least temporarily, so I can play a bit further. But grsecurity is a complex beast...
