From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules: add callCabal2nixWithOptions.
Date: Mon, 13 Aug 2018 10:52:29 +0000
Message-ID: <44424.c412480232@nixpkgs.nixlore.dev>
In-Reply-To: <44424@nixpkgs.nixlore.dev>
References: <44424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44424#issuecomment-412480232
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @ryantm @roberth like @cocreature mentions this is indeed an alternative to #42658.

Advantages of #42658 compared to this PR:

* #42658 doesn't introduce a new function.

Disadvantages  #42658 compared to this PR:

* #42658 convolutes the attribute set for overriding the `callPackage` arguments with the `extraCabal2nixOptions`. It's a nifty idea but a bit magical and harder to discover than `callCabal2nixWithOptions`. However this can be solved by adding some documentation to #42658.

I would go for #42658 if it introduces some documentation. What do you think?
