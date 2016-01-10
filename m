From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 17:58:46 +0000
Message-ID: <12203.c170374651@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170374651
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we could disable the builds for R since those packages tend to compile very quickly, so it shouldn't be too bad for our users if they have to build them themselves.

The Haskell package set could probably be cut down to just those packages that are part of Stackage; that would save approx. 5k builds per platform, i.e. another 15k builds less. People will notice that, however, because many important packages are _not_ part of Stackage and would thus no longer be built.
