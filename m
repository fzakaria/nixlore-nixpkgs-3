From: "joamaki" <joamaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Override core packages in ghc
Date: Tue, 23 Sep 2014 09:54:51 +0000
Message-ID: <3822.c56497220@nixpkgs.nixlore.dev>
In-Reply-To: <3822@nixpkgs.nixlore.dev>
References: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822#issuecomment-56497220
X-GitHub-Login: joamaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've overridden the base packages for a project that was using GHC 7.6.3 but needed a newer bytestring.
It's a bit of a chicken and egg, since you're using the same compiler to build "Setup.hs" and the actual target (i.e. if you override bytestring then you can't load Cabal which uses a different bytestring).

My workaround for this was to patch build-support/cabal to use a different set of GHC package paths for building Setup.hs and then bootstrapping the Cabal library. Note that this breaks for example GHC API which won't be that easy to recompile against new set of base packages. So it's very hacky, but it's doable.

https://gist.github.com/joamaki/1ed34dfe8977995bad72
