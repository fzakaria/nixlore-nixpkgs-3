From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildStackProject can not be used an an imported nix buildInput
Date: Thu, 09 Apr 2020 04:15:49 +0000
Message-ID: <84757.c611318322@nixpkgs.nixlore.dev>
In-Reply-To: <84757@nixpkgs.nixlore.dev>
References: <84757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84757#issuecomment-611318322
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbarker Sorry you're having trouble with this.

`buildStackProject` is not expected to work to actually build derivations (unless you disable sandboxing).  It is really only to support `stack`'s native nix-support.

What you have to do is add all the required packages to your `stack.yaml` (in the `extra-deps` section?).  The top-level `buildStackProject` should be passed `buildInputs` that are necessary for the given package, and _all_ dependencies.  This is quite unlike a normal packaging style in nixpkgs.

If you have trouble getting this working, please feel free to post a simple, reproducible example for me (or someone else) to take a look at.

I'd suggest looking at stack's nix documentation, as well as https://github.com/cdepillabout/post-about-nix-and-haskell/blob/master/2019-08-03-q-and-as-about-nix-for-haskellers.md.

I'm going to close this, since `buildStackProject` is not supposed to be used this way, but please feel free to re-open if I've misunderstood what you're asking.
