From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc - statically linked closure-size
Date: Fri, 23 Mar 2018 09:21:46 +0000
Message-ID: <34376.c375590970@nixpkgs.nixlore.dev>
In-Reply-To: <34376@nixpkgs.nixlore.dev>
References: <34376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34376#issuecomment-375590970
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I think it’s because `HTTP` and `pandoc-types` use their generated `Paths_` module at runtime, so GHC has to embed these paths into the static binary as well. What I don’t know is why apparently all of these paths are embedded, even though e.g. `HTTP` [only uses the version function](https://github.com/haskell/HTTP/blob/28d6c5dde13bbb1a14fae9039cf2f27502029fd0/Network/HTTP/Base.hs#L131).

I get the feeling this sounds like a Cabal bug.
