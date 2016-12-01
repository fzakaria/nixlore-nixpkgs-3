From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heist haskell package: fixed missing test dependency
Date: Thu, 01 Dec 2016 23:35:36 +0000
Message-ID: <20832.c264329220@nixpkgs.nixlore.dev>
In-Reply-To: <20832@nixpkgs.nixlore.dev>
References: <20832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20832#issuecomment-264329220
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this will be fixed upstream: snapframework/heist#98.

I am under the impression that `hackage-packages.nix` is a generated file.  If that is the case we'll need this to be fixed some other way.

This is how I got around the issue temporarily:

```nix
haskell.packages.ghc7103.ghcWithPackages (p: 
  let goodheist = pkgs.haskell.lib.dontCheck p.heist;
      goodsnap  = p.snap.override { heist = goodheist; };
  in [ goodsnap ]
)
```

Edit: Updated upstream note and added some Nix code.
