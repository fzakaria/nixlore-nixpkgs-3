From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bring back `rubyLibs`, as people are still using it.
Date: Tue, 19 May 2015 15:11:04 +0000
Message-ID: <6580.c103541297@nixpkgs.nixlore.dev>
In-Reply-To: <6580@nixpkgs.nixlore.dev>
References: <6580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6580#issuecomment-103541297
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm fairly confused by the whole bundix thing as someone who just wants to use existing ruby gems for other stuff. It seems quite substantially different from all the other nix language ecosystems and I don't really see compelling reason for it to be. It doesn't seem like the common case is someone developing new ruby stuff using nix, but rather wanting nix to be a package manager and thus finding a bunch of existing ruby packages floating around pre-packaged so they don't have to worry about where they come from or what they depend on.

The main impetus was supporting Rails web apps, which _almost always_ depend on Bundler to automatically [`require`](http://ruby-doc.org/core-2.2.2/Kernel.html#method-i-require) all necessary gems (via [`Bundler#setup`](http://bundler.io/v1.8/bundler_setup.html)). Making Rails apps work in Nix would otherwise require patching out a lot of Bundler related stuff, and manually keeping up-to-date a huge list of `require <gem-name-here>`.

The second motivator being that Ruby libs are terrible about maintaining compatibility across minor version bumps, as well as keeping up to date with the API changes of their dependencies. Coupled with the fact that, unlike the package managers for Python/Haskell/etc, Rubygems doesn't provide any way to run tests for a given gem, so you have to either
- cross your fingers and hope that all the gem versions are compatible,
- manually checkout the source for every gem, read the README, setup the gem's special-snow-flake test environment, run the tests, install the gem, and rinse-and-repeat,
- depend on the app author to have done QA with the versions given in the Gemfile they distribute.

The last bullet point is the only sane way to ensure stuff works in the Ruby/Rails world.

So, those are my reasons. I'd _like_ to have just one static set of versions, as we have with other languages. It's just that I assume Ruby libs to be broken until proven otherwise, and I _certainly_ wouldn't trust any packaged Ruby applications to work unless they used precisely the versions the author(s) tested with. Perhaps others are more trusting than me, or perhaps I'm overly bitter, in which case I'll understand if Bundix isn't accepted as default way to package Ruby applications.
