From: "SquircleSpace" <SquircleSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update quicklisp packages
Date: Fri, 04 Aug 2017 15:38:22 +0000
Message-ID: <27829.c320281138@nixpkgs.nixlore.dev>
In-Reply-To: <27829@nixpkgs.nixlore.dev>
References: <27829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27829#issuecomment-320281138
X-GitHub-Login: SquircleSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m still iterating on this. I’ve figured out how to run the test builds the CI system does, so my next attempt should build before I push it.

I don’t think it’s possible to catch all dependencies automatically. Some quicklisp packages are pretty funky. I think I’ve maximized the number of automatically detectable dependencies. Now I’m trying to eliminate unnecessary overrides.

I notice that several quicklisp releases have multiple nix packages currently. I’d like to have one package per release and then, ideally, create aliases to that package for convenience. That way, there’s only one copy of each release in the nix store. Does that sound reasonable?
