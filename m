From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellng: Compile Setup.hs with core packages
Date: Mon, 12 Jan 2015 18:29:05 +0000
Message-ID: <5731.c69619076@nixpkgs.nixlore.dev>
In-Reply-To: <5731@nixpkgs.nixlore.dev>
References: <5731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5731#issuecomment-69619076
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this, I was able to compile `amazonka-core` on `7.8.4` with a scope override. The problem is essentially that if you override a core package that the core `Cabal` depends on, then there is no usable `Cabal` to compile `Setup.hs`.

On the flip side, with this `Setup.hs` can't depend on a non-core Cabal or some other package.

@peti
