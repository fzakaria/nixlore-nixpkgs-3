From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prefix haskell package name with "haskell-"
Date: Sun, 27 May 2018 02:34:14 +0000
Message-ID: <41029.c392300864@nixpkgs.nixlore.dev>
In-Reply-To: <41029@nixpkgs.nixlore.dev>
References: <41029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41029#issuecomment-392300864
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this is fine to look at other things in repology. But shouldn’t haskell packages be prefixed regardless of how repology works? 

I completely agree. After 4a8797d8276aa1bd9c09d1f591eef1bd04adf2ec was commited, nix's "to be built" list became really confusing, so I reverted that commit. I'm really surprised nobody voiced the intention to do the same before now.

In case anyone cares I vote for `ghc-${version}-` prefix. You'd be surprised how helpful that is. Like you'd immediately notice that older `ghc`s are build just for a single `jailbreak-cabal` binary.
