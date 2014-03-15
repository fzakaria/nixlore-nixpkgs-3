From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 10:49:28 +0000
Message-ID: <1957.c37722791@nixpkgs.nixlore.dev>
In-Reply-To: <1957@nixpkgs.nixlore.dev>
References: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957#issuecomment-37722791
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing: It's a bad idea IMHO to frame the subject of this thread as "why XYZ shouldn't be used". I'd rather discuss a constructive solution, i.e. what paradigm _should_ we use to provide multi-version expressions in Nixpkgs?
The best way to tackle that issue would be to survey the current reality, i.e. how many packages exist that continuously require more than one or two versions? (Sometimes packages exist in two versions only for a transition period because of a major update etc. and that case doesn't feel like it's the same thing as we have with packages like gcc that really needed many variants available for a prolonged period of time.)
What implementation techniques do these packages use?
What are the respective advantages and disadvantages in terms of Nix expression size, level of redundancy, readability, etc.
Based on that kind of information it would be much easier to make an objective decision. Without that kind of factual basis, it feels like we're discussing mostly subjective matters of taste and anecdotal evidence.
The problem of variant packages is hard! There is no obvious silver bullet solution -- we can be reasonably certain of that. We'll need a somewhat rigorous and well organized effort to come up with a "standard solution" that's good enough to apply it to all of Nixpkgs.
