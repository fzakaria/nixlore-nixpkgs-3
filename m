From: "ToxicFrog" <ToxicFrog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unfree software is unintuitively hidden for new users
Date: Fri, 14 Jul 2017 12:25:10 +0000
Message-ID: <17126.c315346980@nixpkgs.nixlore.dev>
In-Reply-To: <17126@nixpkgs.nixlore.dev>
References: <17126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17126#issuecomment-315346980
X-GitHub-Login: ToxicFrog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@butterflya: This should also be fixed on the nixos.org package search (which a lot of people, including me, use in preference to `nix-env -q` because it is *much* faster). There's some thoughts on this earlier in the thread, but maybe it should be split out into a different issue -- there's basically three underlying problems there:
- the package list on the website is generated from a build without nonfree software enabled
- the package list doesn't expose the free-ness of software anywhere, and
- the package list has no way to filter by free-ness

I suspect that fixing 2 and 3 on that list are prerequisites for not having fixes to 1 rejected.

E: oh hey, there are existing bugs for this on the nixos-homepage repo *that I already mentioned earlier in this thread* and then forgot about. Whoops.
