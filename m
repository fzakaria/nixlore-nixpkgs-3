From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-helper 0.8.0.2 miss dependencies in nixos
Date: Sat, 25 Aug 2018 12:14:03 +0000
Message-ID: <45515.c415965329@nixpkgs.nixlore.dev>
In-Reply-To: <45515@nixpkgs.nixlore.dev>
References: <45515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45515#issuecomment-415965329
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like any normal Haskell package, you have to override the cabal-helper attribute.
```
let 
  nixpkgs = import <nixpkgs> {};
  extension = self: super: { cabal-helper = self.callHackage "cabal-helper" "0.8.1.0" {}; };
  hp = nixpkgs.haskellPackages.extend(extension);
in
  hp.cabal-helper
```
