From: "tari" <tari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Thu, 01 Mar 2018 08:09:36 +0000
Message-ID: <35557.c369509598@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-369509598
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The package distributed on PyPi doesn't seem to include the library needed to run tests; so you have to get it with FetchFromGitHub if you want to try it.

This is why I didn't switch to fetching from PyPi before- plus there doesn't seem to be any real benefit to getting it from PyPi over github, since we can still fetch by version number.

---

I would probably avoid unpinning every dependency, since it makes it harder to tell what's probably a compatible version in Nix and what needs to be upgraded (or have an old version packaged).

My attempt at 2.12.0 is at https://github.com/tari/nixpkgs/commit/a5d0126f60aaae7dff1975e084fa29bc669507d5 for reference. It built but there were a lot of test failures that I didn't want to try to debug, nor did I try running the output (so it might fail in the same way as this one).

Looking at upstream changes between 2.12.0 (per my attempt) and 2.12.8, the only important thing to us appears to be upgrades to rebulk (0.9) and guessit (2.1.4)- we'll probably need to upgrade both of those, since guessit tends to be very sensitive to rebulk's behavior.
