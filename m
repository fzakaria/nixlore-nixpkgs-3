From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] PyBrain: Mark as broken
Date: Sun, 10 Sep 2017 12:52:56 +0000
Message-ID: <29198.c328340815@nixpkgs.nixlore.dev>
In-Reply-To: <29198@nixpkgs.nixlore.dev>
References: <29198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29198#issuecomment-328340815
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the root cause is that PyBrain is not working with numpy >= 1.12.0 as I reported here:
pybrain/pybrain#217

Seems plausible. I have a package of mine that I need to fix for the same reason.

> I suppose an alternative solution could be to reintroduce the explicit dependency to numpy 1.11. But,
this is not entirely trivial: in c9b4a2f, the versions 1.10, 1.11, 1.12 were folded into a single version.
Also, the numpy dependency is not a direct one, but is implied via scipy

In Nixpkgs we only keep a single version of a package, aside from some special cases, and therefore I am opposed to that kind of solution. In any case, even if we have multiple versions, then packages shouldn't retain a runtime-dependency on a specific version.

> Also, the numpy dependency is not a direct one, but is implied via scipy

That's no problem. You can override the Python package set to point to an older version of `numpy`. Then, the whole package set will use that version of `numpy`.
