From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python: housekeeping
Date: Sat, 10 Feb 2018 11:33:14 +0000
Message-ID: <34807.c364645339@nixpkgs.nixlore.dev>
In-Reply-To: <34807@nixpkgs.nixlore.dev>
References: <34807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34807#issuecomment-364645339
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried installing aiohttp on an ARMv7 machine (Banana Pi) and was shocked to see that it needs to build gfortran first (build is still running after 24h). I think this is because
```
aiohttp -> ... -> multidict -> cython -> numpy (nativeBuildInputs) -> gfortran
```
This change seems to have removed the dependency on gfortran :tada: (because multidict doesn't depend on cython anymore)
However, `nix why-depends` didn't show a dependency on gfortran on my x86_64 machine (I can't run it on ARMv7 since I'd need to complete the build of aiohttp first). Two questions:
1. Does `nix why-depends` also consider `checkInputs` and `nativeBuildInputs`?
2. Is there a way to run it without building first?
