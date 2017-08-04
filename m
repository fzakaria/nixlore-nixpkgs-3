From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update quicklisp packages
Date: Fri, 04 Aug 2017 15:51:31 +0000
Message-ID: <27829.c320284342@nixpkgs.nixlore.dev>
In-Reply-To: <27829@nixpkgs.nixlore.dev>
References: <27829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27829#issuecomment-320284342
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I’m still iterating on this. I’ve figured out how to run the test builds the CI system does, so my next attempt should build before I push it.

Spoiler: `nix-build --no-out-link '<nixpkgs> -A lispPackages'` is good enough more often than not.

>I don’t think it’s possible to catch all dependencies automatically. Some quicklisp packages are pretty funky. I think I’ve maximized the number of automatically detectable dependencies. Now I’m trying to eliminate unnecessary overrides.

Well, booting a fresh image, loading Quicklisp and requiring a system does load some set of systems, so there could be a way to measure this dependency stuff. Just not sure how exactly to do this. Maybe spawning multiple fresh lisp images is needed, after all.

I have a suspicion that you current approach could be amplified by taking transitive closure (or recursive dependencies, or deps-of-deps-of-deps — whatever you prefer to call this, it's the same and it is sometimes annoying)

>I notice that several quicklisp releases have multiple nix packages currently. I’d like to have one package per release and then, ideally, create aliases to that package for convenience. That way, there’s only one copy of each release in the nix store. Does that sound reasonable?

Not sure: this can introduce circular dependencies, for example. For example, `cl-ppcre` and `cl-unicode`.

Thanks for your efforts!
