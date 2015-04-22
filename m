From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix haskellng packages using ghc 7.6.3.
Date: Wed, 22 Apr 2015 15:21:09 +0000
Message-ID: <7510.c95233676@nixpkgs.nixlore.dev>
In-Reply-To: <7510@nixpkgs.nixlore.dev>
References: <7510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7510#issuecomment-95233676
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, you're right. I just noticed that this solution did not function properly when
my build finally crashed.

I had the following problem building with 7.6.3:

> Configuring recaptcha-0.1.0.3...
> Setup: At least the following dependencies are missing:
> xhtml >=3000.0

There indeed is no haskell package named xhtml under
`pkgs/development/haskell-modules/hackage-packages.nix` but only
a package named `xhtml_3000_2_1`.

So the solution was rather to _define_ xhtml to something valid: `xhtml = self.xhtml_3000_2_1;`

See:
https://github.com/jraygauthier/nixpkgs/commit/99a45155c4837f1a739ff1837ee84cdcb472f488

I succeed building and launching _gitit_ using this solution.

I should update the pull request with this new solution.
