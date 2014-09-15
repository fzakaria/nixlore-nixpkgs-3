From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix uses deprecated ghc-pkg package databases
Date: Mon, 15 Sep 2014 00:03:00 +0000
Message-ID: <4062.c55543999@nixpkgs.nixlore.dev>
In-Reply-To: <4062@nixpkgs.nixlore.dev>
References: <4062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4062#issuecomment-55543999
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast reply, something else may be going on then...
http://lpaste.net/1184844119617306624
This is what I'm using as my environment in my config.nix. The package in question that fails is hscolour being built with GHC HEAD, it states that ghc-pkg init must be used and that the old format is no longer supported.

I also needed to patch the hscolour default.nix file to contain this line:
 noHaddock = self.ghc.version >= "7.9";
