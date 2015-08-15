From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-cryptography is failing to build
Date: Sat, 15 Aug 2015 18:21:06 +0000
Message-ID: <9261.c131417796@nixpkgs.nixlore.dev>
In-Reply-To: <9261@nixpkgs.nixlore.dev>
References: <9261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9261#issuecomment-131417796
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I tried to do a little work to resolve this.  My conclusions are sufficiently counterintuitive---I found not one or two, but three reasons that seem like they should have broken cryptography all along---that I feel like I must be doing something wrong.

First, as @domenkozar observed, the `cryptography` dependency on `py` was not stated in its nix expression.  Since this expression doesn't appear to have changed significantly in the last week or so---that being the last time I installed a package that depended on it---I'm confused as to how it ever successfully built without that.

Adding that dependency, I found that the version of `py` that is currently in nixpkgs is older than what `cryptography` expects.  So that's another mark in the "how did `cryptography` ever build" column.

Finally, having updated the dependency, I found that `cryptography` now gets a runtime error during testing.  Again, I don't understand how it ever built.

So I am now trying to upgrade `cryptography` as well.  I will post a PR when I have one, but I am inherently uncertain whether it's the right thing to do because I have no idea why it worked before, or why it broke now.
