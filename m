From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: stop pre-pending "haskell-" to package names
Date: Sun, 30 Aug 2015 17:50:29 +0000
Message-ID: <9538.c136163785@nixpkgs.nixlore.dev>
In-Reply-To: <9538@nixpkgs.nixlore.dev>
References: <9538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9538#issuecomment-136163785
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor, if we end-up having `recurseIntoAttrs` enabled for the `haskellPackages` set, then we would probably need the prefixes again, to disambiguate Haskell packages from others, i.e. to help users distinguish between `curl` (the C library) and `haskell-curl` (the binding to the C library). I don't see that happening in the near future, though.
