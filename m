From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generic-haskell-builder: Overridden Cabal package to be used by Setup.hs is ignored
Date: Mon, 23 Jul 2018 15:05:47 +0000
Message-ID: <43849.c407090608@nixpkgs.nixlore.dev>
In-Reply-To: <43849@nixpkgs.nixlore.dev>
References: <43849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43849#issuecomment-407090608
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused by this statement, as Cabal is not involved choosing versions.

Oh, you are right, of course. I misunderstood the problem. I thought about a Setup-driven build where there are multiple versions of a package and then `cabal configure` picks one and makes it visible but not the others. But that's clearly not happening when building Setup.hs, Cabal is not involved there.
