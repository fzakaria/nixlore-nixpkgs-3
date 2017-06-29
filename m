From: "rcherrueau" <rcherrueau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-packages: use older version of apply-refact with ghc-8.0.x
Date: Thu, 29 Jun 2017 15:54:11 +0000
Message-ID: <26896.c312010536@nixpkgs.nixlore.dev>
In-Reply-To: <26896@nixpkgs.nixlore.dev>
References: <26896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26896#issuecomment-312010536
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should have noticed the comment at the top of `hackage-packages.nix`.

Now, I am wondering if this PR makes sense or not. @peti, I have just read one of your reply on another thread saying that it doesn't make sense to put the 60,000 versions of hackage packages into Nixpkgs. You recommended to go with stack build to save performances of `nix-env` and I understand your point of view. Moreover, `apply-refact==0.3.0.1` only works with GHC 8.0.x. Older and newer versions of GHC are not supported. It means, I have to add two lines in `configuration-hackage2nix.yaml` if we want the support to be full. A first one: `apply-refact == 0.2.*` for GHC 7.x, and a second one: `apply-refact == 0.3.*` for GHC 8.0.x.

Is it worth for Nixpkgs community to apply these changes. What is your opinion, should we mark the PR as abandoned?
