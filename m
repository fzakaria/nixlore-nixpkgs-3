From: "crisoagf" <crisoagf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcjs fails to build
Date: Thu, 21 Jun 2018 20:28:11 +0000
Message-ID: <34783.c399232507@nixpkgs.nixlore.dev>
In-Reply-To: <34783@nixpkgs.nixlore.dev>
References: <34783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34783#issuecomment-399232507
X-GitHub-Login: crisoagf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not fully sure how the haskell stack works in NixOS, so I may be barking at the wrong tree here, but I believe the issue is with cabal2nix, that, for some reason, is not listing semigroups in the dependencies of system-filepath. (Perhaps because of a missing "--compiler" flag, as referred in  NixOS/cabal2nix#257 ?)
