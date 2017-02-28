From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: use makeExtensible
Date: Tue, 28 Feb 2017 07:03:05 +0000
Message-ID: <23192.c282959575@nixpkgs.nixlore.dev>
In-Reply-To: <23192@nixpkgs.nixlore.dev>
References: <23192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23192#issuecomment-282959575
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It looks like #22613 is concerned with the composition of overrides *at the package level*, whereas this is concerned with the *extension of the package set* -- so they're complimentary.

This PR achieves two things:

1. Make composition of extensions do the right thing (so you can, in stages, extend/modify the set), and
2. Make the interface more consistent with the direction that nixpkgs is moving with regard to package set extension (that is, using the `pkgSet.extend (self: super: ...)` construct) -- all while preserving backwards compat with previous uses of the `haskellPackages.override { overrides = self: super: { ... }; })`)

The problem @ryantrinkle et al ran into was that in the following pseudo code the second `override` drops any new packages added (or old packages changed) in the first `override`: `(ghc.override { ... }).override { ... }`. That appears to be out of scope of #22613.
