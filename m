From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia Pkgs in NixOS
Date: Mon, 24 Apr 2017 19:56:54 +0000
Message-ID: <20649.c296804784@nixpkgs.nixlore.dev>
In-Reply-To: <20649@nixpkgs.nixlore.dev>
References: <20649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20649#issuecomment-296804784
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday I had a short look at it. 
https://github.com/FRidh/nixpkgs/tree/julia

Implemented thus far is
- a function for building a Julia package. It will definitely need some more work, but the basic thing is there.
- fix-point combinator based package set
- `buildEnv`, `withPackages`. We might want to use `JULIA_HOME` for this.
- some other helper functions.
- a script to take the official packages index and create JSON.
- uses `JULIA_LOAD_PATH` to build up a path with Julia modules.

To do:
- have a function for building official packages
- parse the data in the JSON further so we can extract platform-dependent dependencies and version constraints.
- decide where packages should live. The current `julia.site` seems to me like the proper location
- decide what to do with precompiled modules. The first time you import a module with Julia it precompiles it (like Python's `.pyc`). Ideally we would put this in the same derivation as the actual module code.

What's most important I think though is to decide on how we expect it to work with impure paths. Do we want to be able to *also* install packages using Pkg.add() or not? And if so, where should it put it?

Note the code is quite a mess at this point, and I just dumped everything in one commit. I won't have time to look at this for at least another week, and I might not even continue since I don't use Julia myself.
