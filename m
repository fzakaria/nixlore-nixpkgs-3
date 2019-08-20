From: "taojang" <taojang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda doesn't build in master
Date: Tue, 20 Aug 2019 00:21:31 +0000
Message-ID: <57746.c522802804@nixpkgs.nixlore.dev>
In-Reply-To: <57746@nixpkgs.nixlore.dev>
References: <57746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57746#issuecomment-522802804
X-GitHub-Login: taojang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into the same issue. But I've found a workaround using overlay.
```
cat ~/.config/nixpkgs/overlays/agdastdlib.nix                                              ~
self: super: 
{
  AgdaStdlib = super.AgdaStdlib.override {
    agda = super.agda.override {
      Agda = self.haskell.packages.ghc844.Agda;
    };
  };
}
```
Then I can install both agda and agda-stdlib
```
nix-env -f "<nixpkgs>" -iA haskell.packages.ghc844.Agda
nix-env -f "<nixpkgs>" -iA AgdaStdlib
