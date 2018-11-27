From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell mkDerivation env attribute sucks in the source
Date: Tue, 27 Nov 2018 22:41:21 +0000
Message-ID: <51079.c442245974@nixpkgs.nixlore.dev>
In-Reply-To: <51079@nixpkgs.nixlore.dev>
References: <51079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51079#issuecomment-442245974
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also explains why it didn't blow up with `bytestring` and `base`: These libraries are packaged with ghc, so they're really `null` (check with `nix eval nixpkgs.haskellPackages.base`), which means that the helper functions won't be able to determine any dependencies for these, so `haskellBuildInputs` of those will be `[]`, meaning `concatMap (p: p.haskellBuildInputs) packageInputs = []`, so the `filter` doesn't even call the function doing the strict derivation thing because there are no elements to filter.
