From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symbiyosys: add smt solver backends as optional deps
Date: Tue, 03 Dec 2019 20:48:05 +0000
Message-ID: <71402.c561350198@nixpkgs.nixlore.dev>
In-Reply-To: <71402@nixpkgs.nixlore.dev>
References: <71402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71402#issuecomment-561350198
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry this has taken so long to get back to. My basic position is this: I agree with @emilazy here, and I think generally injecting all of these backends is probably not a good idea by default. However, I also agree there's a balance to be struct between "works out of the box" and "minimal closure size", and having symbiyosys work out of the box is desirable.

Therefore, I'd like to see this PR simply add `yices` as a propagated build input, so things will work by default. But I would prefer if that were all it did, with no other options. The minor nit you mentioned is still real, but in general it's true a lot of other ways inside nixpkgs, and going against the grain here leads to a lot more code for us to maintain for a bunch of solvers going forward. Personally I normally use some 'outer' derivation to wrap the others together with a consistent setup in such cases, which is what I'd suggest going for in cases like this if alternative solvers are really needed for your uses.
