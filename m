From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.djinn fails to build
Date: Mon, 25 Feb 2019 22:52:02 +0000
Message-ID: <56024.c467216966@nixpkgs.nixlore.dev>
In-Reply-To: <56024@nixpkgs.nixlore.dev>
References: <56024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56024#issuecomment-467216966
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry it should be `pkgs.haskell.packages.ghc822` for the package set
and `pkgs.haskell.packages.ghc822.ghc` for the compiler.
So you can include `pkgs.haskell.packages.ghc822.ghc` in your systemPackages for example.
Also to get a shell with djinn you would use `pkgs.haskell.packages.ghc822.ghcWithPackages (ps: [ps.djinn])`
