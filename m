From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: compilation with stack fails because argument list to hsc2hs is too long
Date: Tue, 08 Jan 2019 08:39:43 +0000
Message-ID: <49206.c452217208@nixpkgs.nixlore.dev>
In-Reply-To: <49206@nixpkgs.nixlore.dev>
References: <49206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49206#issuecomment-452217208
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Unfortunately this doesn't appear to fix it for me.

In https://github.com/NixOS/nixpkgs/pull/53618#issuecomment-452180929 you said:

> [#53618] doesn't look like it fixes [#49206]. I'm starting to wonder if there's something going on in either stack/cabal here?

That's what I was thinking as well.

@nh2 sent a PR to cabal that fixed #41340 for most things:

https://github.com/haskell/cabal/pull/5356

However I'm wondering if somewhere else in Cabal also needs to be fixed.  I'm wondering if the place where `hsc2hs` is called from `cabal` also needs a similar fix to https://github.com/haskell/cabal/pull/5356.  I actually tried to look into this myself, but I couldn't really figure out a good workflow for patching cabal, rebuilding GHC, testing with stack, etc.
