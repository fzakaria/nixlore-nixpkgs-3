From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript-0.11.7 fails to compile
Date: Wed, 29 Nov 2017 21:07:40 +0000
Message-ID: <32138.c347996527@nixpkgs.nixlore.dev>
In-Reply-To: <32138@nixpkgs.nixlore.dev>
References: <32138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32138#issuecomment-347996527
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is failing since the `purescript` haskell package now has a dependency on `optparse-applicative-0.14.0.0`.  The build error is due to it trying to build with `optparse-applicative-0.13.2.0` which is the default version in nixpkgs.

~~I'd be interested in helping to fix this but am not sure where to override its dependent package.~~

Figured it out :)
