From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: remove unused LDFLAGS in generic-builder
Date: Fri, 20 Jul 2018 19:21:39 +0000
Message-ID: <43825.c406702593@nixpkgs.nixlore.dev>
In-Reply-To: <43825@nixpkgs.nixlore.dev>
References: <43825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43825#issuecomment-406702593
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Couldn't some build script in principle compile and run some C code that say, generates numeric tables that get embedded in the source code or whatever? Sounds like #43713 achieves the same thing as this PR except breaking such cases.

I'm a little bit confused because I think the effect of these two PRs should be the same.

I think you're right that in theory a package could have something installed in ```$out/lib/lib*``` & want it. But GHC's package.conf.d stuff provides a way to configure the location of these libraries. They shouldn't be relying on LDFLAGS anyway (they can set library locations with ```library-dirs```). I think we want GHC+Cabal to handle as much here as possible.
