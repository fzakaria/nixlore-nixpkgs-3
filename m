From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Aspell returns an empty dictionary list
Date: Fri, 29 Dec 2017 18:07:23 +0000
Message-ID: <29492.c354480201@nixpkgs.nixlore.dev>
In-Reply-To: <29492@nixpkgs.nixlore.dev>
References: <29492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29492#issuecomment-354480201
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@01mf02 when we have tools that have (optional) run-time dependencies, there are basically two options one can take:
1. Write the derivation so that during run-time it searces `PATH` and the Nix profiles and whatever other env variables
2. Record absolute paths to all dependencies, so that everything is pulled in.

You can install `aspell`, and its dictionaries separately, and `aspell` can function this way by scanning the profiles for the dictionaries. This is an implementation of solution 1). The `aspellWithDicts` function does 2).

Which approach are you interested in, and what is not working for that approach? Looking at the two implementations, it seems `aspellWithDicts` doesn't set `data-dir`.
