From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sat, 12 Jan 2019 06:58:27 +0000
Message-ID: <39871.c453725336@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-453725336
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not a fan of that, since it moves the responsibility for listing the sessions in the package from packager to user.

Yes, that's the downside. Lets go forward with passthru then :+1: 

> Yeah, I think this should be validated in the module.

That would be good.

> While technically feasible, I do not think it is a good idea since it mixes two different concerns: making session files available and choosing a default session file.

Yes, I was thinking of checking that the sessions provided in passthru is actually present, hopefully catching any typos or changing .desktop names as early as possible. I agree that it doesn't make much sense checking the default session there.

> Since the session files are a new mechanism there should not be any breakage.

Regarding this, could we rename to the simpler `sessionPackages`?

I'll try to write something like this up shortly.
