From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda-categories: init at 0.1
Date: Tue, 17 Dec 2019 00:53:56 +0000
Message-ID: <74773.c566320955@nixpkgs.nixlore.dev>
In-Reply-To: <74773@nixpkgs.nixlore.dev>
References: <74773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74773#issuecomment-566320955
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>cc @Fuuzetsu as I think you know what is going on with agda stuff.

Haven't touched any of it for years, I think there were some improvements others have done on top of my initial version. If you need more eyes, `git blame` the Agda builder I think.

>I had to patch the .agda-lib file to remove the dependency as otherwise it fails saying it cannot find it. This is due to the way the agda infrastructure is set up on nix I believe, it might be worth fixing this instead of hacking round it like I have done

The whole [agda-lib system](https://agda.readthedocs.io/en/v2.5.2/tools/package-system.html) didn't exist back when I originally wrote the nix stuff. nix was actually the very first Agda package manager if you will. I think probably in the long run we should support it like we do with cabal for Haskell &c.

>This took 18GB of ram to build, can hydra cope with that

:man_shrugging: , I think you can mark it to not be built on Hydra but it might be fine.
