From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 01 Dec 2015 18:36:07 +0000
Message-ID: <11094.c161057113@nixpkgs.nixlore.dev>
In-Reply-To: <11094@nixpkgs.nixlore.dev>
References: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094#issuecomment-161057113
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch I am generally against the proliferation of "magic attributes" too, but `__toString` is nice in that I believe we can use it to net reduce special cases, e.g. `builtins.derivation` could just return a string and `mkDerivation` leverage `__toString`.

I would love to go all the way on the nixpkgs side of things: stop cheating with throwing, and propagate `meta.broken` `meta.platforms` `meta.platforms` and `propagated*BuildInputs` with normal nix-expressions. But I view that as orthogonal and complementary to the `__toString` change.
