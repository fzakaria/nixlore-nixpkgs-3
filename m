From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.texmath: fix ghc710x build inputs
Date: Wed, 07 Sep 2016 17:40:51 +0000
Message-ID: <18397.c245359710@nixpkgs.nixlore.dev>
In-Reply-To: <18397@nixpkgs.nixlore.dev>
References: <18397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18397#issuecomment-245359710
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `executable` flag defaults to `false`, which means that the `texmath` executable won't be built. Therefore, the build does not actually depend on `network-uri`. Cabal 1.24.x knows this and the build works fine without that library, but GHC 7.10.x uses an older version of Cabal  -- which does not handle this case correctly -- and therefore the build fails unless the library is present (even though it's not going to be used). It's a very unfortunate situation.
