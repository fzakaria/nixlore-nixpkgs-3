From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Newer haskell cmdlib version 0.3.6 is no longer marked as broken.
Date: Wed, 19 Aug 2015 03:56:36 +0000
Message-ID: <9316.c132438993@nixpkgs.nixlore.dev>
In-Reply-To: <9316@nixpkgs.nixlore.dev>
References: <9316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9316#issuecomment-132438993
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmdlib does compile.

darcs-fastconvert does not compile: the hashed-storage dependency fails to compile.  I'm not sure of the intent of the "dontDistribute" marker (disable hydra builds?); should that be converted to markBroken, or do you no longer wish to use the latter?

The ivory packages do not compile: haskell-ivory has duplicate instance declarations. This is also marked dontDistribute.

The laborantin-hs package does not compile.  This is also marked dontDistribute.

Unless you would prefer that I update any of the above to be markBroken instead of dontDistribute, I don't think there's anything else that should be included in this patch.
