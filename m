From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add docFn to lib, to automatically generate documentation for lib functions
Date: Sat, 29 Jul 2017 14:21:33 +0000
Message-ID: <23505.c318834195@nixpkgs.nixlore.dev>
In-Reply-To: <23505@nixpkgs.nixlore.dev>
References: <23505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23505#issuecomment-318834195
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My testing suggests this does not appreciably harm performance in some limited testing. @LnL7 also did some testing, and his results agreed with mine. I think we should continue with this route by setting up an eval on hydra to see how it really behaves. Perhaps also merging in some functionality /feedback from https://github.com/NixOS/nixpkgs/pull/27394 like:

 - types in an attribute
 - @edolstra's inputs / output example here for tests: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-316402342

I did also make lib a fixed-point to make it easier to replace the docsfn (https://github.com/NixOS/nixpkgs/compare/master...grahamc:fixed-lib) but I'd rather not merge this.
