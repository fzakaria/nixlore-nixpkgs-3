From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell infra: Use splicing like normal `callPackage`
Date: Wed, 11 Jul 2018 14:58:31 +0000
Message-ID: <43264.c404200836@nixpkgs.nixlore.dev>
In-Reply-To: <43264@nixpkgs.nixlore.dev>
References: <43264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43264#issuecomment-404200836
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirelagin hehe not quite! https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L111 prevents splicing on `ghc` and `buildHaskellPackages`, just as we do for  `buildPackages` in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/splice.nix#L117 (and ..err..um.. also should do for `stdenv` there too!). [It hasn't yes been a problem for `stdenv` because `stdenv.cc` becomes a dep purely on the bash level.]
