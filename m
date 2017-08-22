From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell infra: Make sure packages get custom stdenv
Date: Tue, 22 Aug 2017 20:31:20 +0000
Message-ID: <28478.c324143061@nixpkgs.nixlore.dev>
In-Reply-To: <28478@nixpkgs.nixlore.dev>
References: <28478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28478#issuecomment-324143061
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> Where exactly would you like to override stdenv 

Since `74f5fe5`,
```nix
callPackage makePackageSet { stdenv = ...; }
```

> Are you aware that hackage-packages.nix binds stdenv as an argument?

What about stand-alone `cabal2nix`? `stdenv` would be unbound unless it is a set-pattern parameter.
