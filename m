From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 07 May 2014 09:10:02 +0000
Message-ID: <2447.c42404922@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42404922
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@errge, personally, I don't see the problem. The fact that Nix makes the dependency on `tzdata` visible is not a bug to me -- it's a feature that we should preserve. On any random Linux distribution, it's possible to convert a time stamp between two times zones and arrive at result _A_, but when you run the same program again an hour later, it will suddenly result in _B_ because meanwhile, the system administrator has updated the installation and that changed the time zone definitions. If you do things properly with Nix, then this cannot happen, because programs that depend on time zone definitions have a dependency on the time zone data base! So even if the system administrator updates the system, then a proper Nix program would still give the result it used to given before the update. That's the kind of stuff I like about Nix, and I don't care that dealing with that system is slightly more "inconvenient" than it is on other distributions, because the advantages I get from that outweigh the inconvenience.

The argument that "setting TZ alone works on any other Linux distribution" is not a strong argument for me. Calling /usr/bin/perl works any other Linux distribution, too, but that doesn't mean having /usr/bin/perl is a good idea, right? Setting TZ and expecting a result even though there's no time zone database configured is not a good either, yet that's what you want, apparently.

Having said that, I don't feel strongly about this issue. If you guys say that this change is important to you and that you want tzdata to become a part of glibc, then it's okay with me. Personally, I wouldn't do it, but I don't expect any serious problems because of that change either, so I guess that makes me neutral.
