From: "carlosdagos" <carlosdagos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.mattermost-api: skip check
Date: Wed, 15 Aug 2018 09:41:56 +0000
Message-ID: <45053.c413147075@nixpkgs.nixlore.dev>
In-Reply-To: <45053@nixpkgs.nixlore.dev>
References: <45053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45053#issuecomment-413147075
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I debated with myself for a while where to place this, and I don't think this override is because of Nix entirely since requiring a mattermost server is very similar to [what happens with the mysql libs, for example](https://github.com/NixOS/nixpkgs/blob/a783f7f72560a3046f3b08f27ed2521b219eb059/pkgs/development/haskell-modules/configuration-common.nix#L78-L80). 

Additionally, in [`configuration-nix.nix`](https://github.com/NixOS/nixpkgs/blob/a783f7f72560a3046f3b08f27ed2521b219eb059/pkgs/development/haskell-modules/configuration-nix.nix#L7-L11) it is stated:

> \# [..] one of the following reasons:
> \#
> \# * packages that hard code the location of native libraries, so they need to be patched/
> \#   supplied the patch explicitly
> \# * passing native libraries that are not detected correctly by cabal2nix
> \# * test suites that fail due to some features not available in the nix sandbox
> \#   (networking being a common one)

I don't think those apply to this case, except for maybe the 3rd one?

Thanks for having a look @mpickering. I'm happy to move this override if I'm mistaken 😄
