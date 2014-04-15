From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: New expressions for ipprint, Extra, bzlib, Unixutils
Date: Tue, 15 Apr 2014 08:47:53 +0000
Message-ID: <2264.c40458589@nixpkgs.nixlore.dev>
In-Reply-To: <2264@nixpkgs.nixlore.dev>
References: <2264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2264#issuecomment-40458589
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal2nix has a function that maps these library names to the appropriate (set of) Nix package name. I made the appropriate changes in https://github.com/NixOS/cabal2nix/commit/e57404b1a702e7633298327f6deb67c4d0471d2d and merged your commit. Thank you very much!

By the way: it's unnecessary to pass `glibc`; that package is in `stdenv` and every build has access to it. Also, "glibc" doesn't exist on platforms other than Linux, so leaving it out actually makes the build more portable.
