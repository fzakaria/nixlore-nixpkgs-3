From: "pwm" <pwm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC too big for Hydra (aarch64 ATM)
Date: Wed, 21 Jun 2023 16:23:07 +0000
Message-ID: <66277.c1601150484@nixpkgs.nixlore.dev>
In-Reply-To: <66277@nixpkgs.nixlore.dev>
References: <66277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66277#issuecomment-1601150484
X-GitHub-Login: pwm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://gitlab.haskell.org/ghc/ghc/-/issues/17051 no one has investigated this issue upstream in the past 3 years... thus I'd like to gently advocate for just raising the 2GB limit if at all possible? I understand the general need of an upper limit but why a seemingly overly conservative/restrictive 2GB in 2023? Is there any reason behind 2GB or is it just an arbitrary number that was chosen once? Since this issue was opened Apple made aarch64 much more prominent and not being able to profile haskell programs on it is pretty bad. Is cost the primary reason of not wanting to raise the limit? If yes is it possible to do some simple impact analysis on the cost increase of eg. doubling it?
