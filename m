From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.category fails to build
Date: Wed, 15 Aug 2018 16:25:07 +0000
Message-ID: <44565.c413252352@nixpkgs.nixlore.dev>
In-Reply-To: <44565@nixpkgs.nixlore.dev>
References: <44565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44565#issuecomment-413252352
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem seems to be that Setup compilation depends also on ```alg``` because of ```Prelude.hs```, but the corresponding cabal file is missing ``` setup-depends:   alg >=0.2 && <0.3```.
If you want to use the category package for now you can create an override as described [here](https://nixos.org/nixpkgs/manual/#how-to-override-package-versions-in-a-compiler-specific-package-set).
