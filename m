From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Tue, 28 Feb 2017 07:22:07 +0000
Message-ID: <23192.c282962540@nixpkgs.nixlore.dev>
In-Reply-To: <23192@nixpkgs.nixlore.dev>
References: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192#issuecomment-282962540
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realize a (potentially) better way to underline the difference/independence of this PR and #22613:

Even with #22613 merged, a chain of `haskellPackages.override`'s will be broken (e.g. the last call wins and any packages added in the initial calls are dropped on the ground) without this PR.

If we revert #22613 and instead merged this PR, a chain of `overrideCabal` would be ill-behaved, but you could still add new packages to the set, and indeed you could also chain `overrideCabal` but with the caveat that you might not get what you expect.

With both PRs, you can both extend the package set *and* compose `overrideCabal` and get the intuitive/expected result.

The two PRs operate at two different levels (modification of an individual package *vs* modification of the haskell package set fixpoint), and both are needed for composition as a whole to work as expected.
