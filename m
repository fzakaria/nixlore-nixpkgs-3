From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix install failure
Date: Mon, 02 Jul 2012 13:47:19 +0000
Message-ID: <30.c6708571@nixpkgs.nixlore.dev>
In-Reply-To: <30@nixpkgs.nixlore.dev>
References: <30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30#issuecomment-6708571
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I see the problem. If a derivation's name attribute can be evaluated without an assertion failing but any of the meta attributes cause a failed assertion during evaluation, this issue will occur. So the problem isn't directly the assertion in 6.10.1-binary.nix, but the fact that meta.platforms in 6.10.4.nix and 6.12.3.nix is set to ghc.meta.platforms, where ghc is presumably 6.10.1-binary.nix.

I see two solutions we can implement right away: move the common meta information outside of the assertion and the binary and final derivations reference that same place, or build these versions of ghc with a binary that works on all platforms(which is not a good solution IMO)

Additionally, it's possible some change to nix could ameliorate this, but I'd have to investigate exactly where the AssertionError is  being thrown and why. @kosmikus are either of the two solutions above palatable?
