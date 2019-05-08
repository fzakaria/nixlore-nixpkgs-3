From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: node-packages' generate.sh makes many duplicate requests
Date: Wed, 08 May 2019 04:39:46 +0000
Message-ID: <60864.c490344368@nixpkgs.nixlore.dev>
In-Reply-To: <60864@nixpkgs.nixlore.dev>
References: <60864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60864#issuecomment-490344368
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last time I looked at this, I got as far as "it's uses javascript" (not my strongest :3), "it caches lookups based on nix AST of the expression evaluated", dunno if I found if AST's were different (perhaps in unimportant ways) or if there was a bug in the caching.  Oh, and because javascript is confusing :P it might be the case that the cache works just fine but is limited to each invocation, and we're invoking it for each package or something?

Haha, hope this helps! Fixing this would help a lot, and facilitate more regular updating.
