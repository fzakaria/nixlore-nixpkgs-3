From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make cabal install fail
Date: Sat, 25 Oct 2014 22:11:48 +0000
Message-ID: <4666.c60499245@nixpkgs.nixlore.dev>
In-Reply-To: <4666@nixpkgs.nixlore.dev>
References: <4666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4666#issuecomment-60499245
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could still cabal install inside a cabal sandbox: if you have a project set up precisely for that workflow already (by a workplace or whatever) then it might be valid to use cabal install in that setting until you manage to port it all to nix. I don't advise this myself but it is a possibility.

So I would say, yes, make `cabal install` print big fat warning (how? what's the exact patch we need here?) but don't make it fail, or at least provide a way to say `--yes-I-really-want-this`.

I'm afraid that even if this was documented in beautiful words in the manual, most people try things first and check manual second. Maybe asking the user to read the manual when `cabal install` is invoked is the sensible thing to do here.
