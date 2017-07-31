From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra: make language configurable via `config.nix`
Date: Mon, 31 Jul 2017 18:54:01 +0000
Message-ID: <27766.c319162469@nixpkgs.nixlore.dev>
In-Reply-To: <27766@nixpkgs.nixlore.dev>
References: <27766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27766#issuecomment-319162469
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it feels (at least for me, but I can be wrong) way more convenient to adjust configuration parameters using the `config.nix` rather than overriding derivations to modify parameters.

I think it is in principle fine to provide functions in Nixpkgs. You could have a function there that takes the arguments you want to present and build a derivation from that. This is often not done because, while it could be more convenient from a UI point of view, it requires more effort to create and maintain such a layer, while in the end it will be hardly used. This is also why it is typically recommended to use `overrideAttrs` to override build flags, instead of us presenting every possible option as a function parameter.

> I've seen this pattern used by several other packages

Unfortunately, yes...
