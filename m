From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please backport ghc-8.8.3 into release-19.03
Date: Fri, 17 Apr 2020 00:21:58 +0000
Message-ID: <85100.c614965457@nixpkgs.nixlore.dev>
In-Reply-To: <85100@nixpkgs.nixlore.dev>
References: <85100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85100#issuecomment-614965457
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mhwombat 

> is there any way to fix this without having to switch to nixos 20?

@nh2's suggestion is what most people do.  Use a shell.nix file for `stack`.  There are directions in the Stack documentation about how to do this.

The other solution is just to open a PR backporting ghc883 to the to 19.09 branch.  This would help the most people in the Nix community.

If you're not sure how to do this, the easiest thing would be to look for a PR adding ghc883 to the `master` branch, and then do that same thing but to the `release-19.09` branch.

If you send this PR, I'll merge it in.
