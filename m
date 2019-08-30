From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overriding cabal in ghc
Date: Fri, 30 Aug 2019 16:55:41 +0000
Message-ID: <67761.c526673566@nixpkgs.nixlore.dev>
In-Reply-To: <67761@nixpkgs.nixlore.dev>
References: <67761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67761#issuecomment-526673566
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can I revert to the previous situation ?

You can't, really. Nixpkgs makes no effort to support `cabal-install` 2.x now that 3.x is out.

What you can do is ...

1. use an older version of Nixpkgs.
2. use a release branch like `release-19.03` which doesn't update to the latest version ASAP.
3. bother upstream to fix their code in HIE to prefix all `cabal-install` commands with `v1-` to make sure they work properly with recent version of the tool.
4. make an effort to add `cabal-install` 2.4.x to your local copy of Nixpkgs through an override.
https://nixos.org/nixpkgs/manual/#how-to-create-nix-builds-for-your-own-private-haskell-packages has plenty of relevant documentation.

I hope this helps!
