From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: path collision between .pytest_cache
Date: Thu, 10 May 2018 05:20:45 +0000
Message-ID: <40259.c387954882@nixpkgs.nixlore.dev>
In-Reply-To: <40259@nixpkgs.nixlore.dev>
References: <40259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40259#issuecomment-387954882
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, I did not know about the `.pytest_cache` files. It seems they are created when we use `pytest $out`. 

I've fixed the build of `traitlets` on master and the issue specifically to that package in 3390592cfc5d5406f7316a31661e6b0eeb2d352b.

> I wonder if they aren't needed any more?

These are needed because the default `checkPhase` does `python setup.py test` which fewer and fewer packages use.
