From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 04 Jun 2018 02:22:49 +0000
Message-ID: <40013.c394217336@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-394217336
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that it might actually be best to fix this in cabal itself:

The relevant code is here:

https://github.com/haskell/cabal/blob/d6b829ddc77859e6b2b5d49bb249e9859b81248b/cabal-install/Distribution/Client/ProjectPlanning.hs#L1815

Basically I think that we need to do some deduplication there, perhaps simply by changing the type of the object in question to Set from list.
