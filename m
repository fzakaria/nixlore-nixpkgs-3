From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell doesn't build on current nixpkgs
Date: Wed, 15 Apr 2015 08:47:04 +0000
Message-ID: <7386.c93264931@nixpkgs.nixlore.dev>
In-Reply-To: <7386@nixpkgs.nixlore.dev>
References: <7386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7386#issuecomment-93264931
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to run IHaskell after the modifications on this pull-request: #7380.

I use this `default.nix`:

```
let
  pkgs = import /home/utdemir/nixpkgs {};
in
  pkgs.stdenv.mkDerivation {
    name = "python-nix";
    version = "0.1.0.0";
    src = ./.;
    buildInputs = [ pkgs.python34Packages.ipython
                    (pkgs.haskellngPackages.ghcWithPackages (p: with p; [
                      ihaskell 
                    ]))
                  ];
  }
```

And run IHaskell notebook with:

```
ihaskell install -l $(ghc --print-libdir) && ipython notebook --kernel=haskell
```
