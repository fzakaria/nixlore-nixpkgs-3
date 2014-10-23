From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra serves GHC 7.8.x binaries for Darwin that contain a broken Haddock executable
Date: Thu, 23 Oct 2014 11:52:27 +0000
Message-ID: <2689.c60227806@nixpkgs.nixlore.dev>
In-Reply-To: <2689@nixpkgs.nixlore.dev>
References: <2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2689#issuecomment-60227806
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu: I think the ideal thing to do here it to get you some OS X access via ssh. I would do this if it were my own machine but my macbook belongs to work so I really can't do that. I'm going to see if I can acquire an OS X machine that you could access.

In terms of debugging this myself, I would be up to do that if I knew what to do. You mention looking in the Paths_ file - when/where does this get generated? Do I have to build ghc locally? When I do this it all magically works, or at least did last time I tried the `build-use-substitutes false` work around further up the thread.

Would it be useful for me to run the bad haddock on `Bug298.hs` to verify that it is actually version 2.14.3+? I can do that.

I'm a fan of the patch for now, if it makes stuff work. There probably won't be a new GHC for a while by which time we should perhaps have a pure OS X platform, which may fix things?
