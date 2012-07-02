From: "kosmikus" <kosmikus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal2nix install failure
Date: Mon, 02 Jul 2012 06:24:07 +0000
Message-ID: <30.c6701272@nixpkgs.nixlore.dev>
In-Reply-To: <30@nixpkgs.nixlore.dev>
References: <30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30#issuecomment-6701272
X-GitHub-Login: kosmikus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit puzzled here. It looks like the assertion is triggered simply because the name-matching tries to evaluate the meta-information of that file, and the platform check fails. However, similar patterns are used all over the place. How would this assertion-check be different from the assertion check in, say, opera?

Two questions: (1) if you install via -iA, does the error go away? (2) does ghc-6.10.1-binary actually get installed on your system as a part of installing cabal2nix?
