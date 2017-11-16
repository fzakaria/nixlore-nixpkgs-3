From: "robinvd" <robinvd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request for new package: haskell-ide-engine
Date: Thu, 16 Nov 2017 17:00:47 +0000
Message-ID: <31697.c344988902@nixpkgs.nixlore.dev>
In-Reply-To: <31697@nixpkgs.nixlore.dev>
References: <31697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31697#issuecomment-344988902
X-GitHub-Login: robinvd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth i tried only putting only .nix files in the repo, but the repo has sub packages. When nix tries to build those the licence file is in ../LICENSE and nix does not accept that (since only the sub package is copied into the nix store). 

We would need a patch for coping the licence file and changing the .cabal files or make a pull request in the hie project

> @robinvd, how was your experience packaging hie? Do you think it would be a burden on nixpkgs?

it was not difficult, for almost all my big haskell projects i make an out of tree nixpkgs like this one.

I had to run cabal2nix on every subpackage. Only thing is they use specific versions of dependencies (in the stack file you can see this). So i had to make a nix file based on the specific commit. Does nixpkgs allow non newest package dependencies?

I don't know if nixpkgs likes it if the tests are disabled, but multiple packages failed on the tests so i just wrapped everypackage in notest (also builds faster).

> Upstream everything his work into the haskell-ide-engine megarepo (if maintainers agree)
Integrate it into nixpkgs (which is what this issue is about)

I like one of these options the best (or both). I can have a look at a patch for the license or make an issue at hie repo this weekend. I have no experiance with nixpkgs but would love to make a contribution to my daily OS that i use on all my devices.

 @romildo if you want to build it right now you can: clone my repo and build it with ```nix-build default.nix -A haskell-ide-engine``` or add it to your nix-channel's (the channel url is https://github.com/robinvd/robinpkgs/archive/master.tar.gz). And then do nix-env -i `haskell-ide-engine`
