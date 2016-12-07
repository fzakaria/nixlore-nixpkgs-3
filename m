From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cabal: enable multi-threaded builds with GHC 7.8.x or later"
Date: Wed, 07 Dec 2016 20:48:08 +0000
Message-ID: <4554.c265568726@nixpkgs.nixlore.dev>
In-Reply-To: <4554@nixpkgs.nixlore.dev>
References: <4554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4554#issuecomment-265568726
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While GHC 8.0.2 builds interface files deterministically, there's still some work left with making it hard to break in the future.[1]

Hmm it looks like we don't have strong guarantees that it won't break for future versions at this time unfortunately. So even if we did enable parallel builds it might bite us again.

[1] https://ghc.haskell.org/trac/ghc/ticket/4012#comment:235
