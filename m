From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override core packages in ghc
Date: Wed, 27 Aug 2014 18:15:14 +0000
Message-ID: <3822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3822
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `doctest` haskell package depends on `transformers` and `ghc` (as a library), and `ghc` has `transformers-0.3.0.0` as a core package. Trying to build an override of `doctest` with `transformers` set to `transformers_0_4_1_0` therefore fails with:

> Warning: This package indirectly depends on multiple versions of the same
> package. This is highly likely to cause a compile failure.
> package ghc-7.8.3 requires transformers-0.3.0.0
> package doctest-0.9.11 requires transformers-0.4.1.0

Is there any way to fix this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3822
