From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Sun, 23 Jul 2017 18:54:49 +0000
Message-ID: <27427.c317273949@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317273949
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I'm not against reverting---it would be more work for me as other commits of mine on top rely on it and also would have to be reverted but I have already caused more work and pain than than that from the reversion for many other people.

But I do think the line-based way is ultimately better, which I think everyone agrees. Insofar that the patches move us one step closer to that, and do not interfere with a revert, I see no issues with merging them once I can test them.

Also, keep in mind 

 - For users that *can* update Nix manually, doing so is a more immediate solution than waiting for the channels to catch up to the revert.

 - As this PR has been merged, it already destined to hit master at some point.
