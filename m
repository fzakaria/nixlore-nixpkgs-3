From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Work on Haskell GHC wrapping.
Date: Sun, 05 Oct 2014 17:12:43 +0000
Message-ID: <4065.c57944564@nixpkgs.nixlore.dev>
In-Reply-To: <4065@nixpkgs.nixlore.dev>
References: <4065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4065#issuecomment-57944564
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti, thank you very much for your effort in reviewing the proposed changes, and for giving me very helpful feedback! Thanks!

I'm with you that patching GHC puts an additional burden onto the maintainers, and I think I have a way to restructure my changes so that they work without patching GHC. I think I'll parse the environment variable GHC_PACKAGE_PATH to see whether it ends with a ":", which tells GHC to use its hard coded location for the global packages db, or if it does not end with ":", in which case GHC uses the last path as global packages db. So if I append a new path, without trailing ":", to GHC_PACKAGE_PATH only if GHC_PACKAGE_PATH ends with ":", then I think it should have the same effect as what I introduced with my patch.

When you're saying that you're not using ghc-wrapper, I assume you work with ghcWithPackages then?
I personally like to have both options of declaring an Haskell environment, and of installing packages quickly on the command line if I have to test something.
BUT: I think there is work underway to introduce a more declarative configuration of user environments, like we have it for NixOS. That could make the default Haskell environment that is available in a normal user environment declarative as well, and would probably be a good point to move from ghc-wrapper to ghcWithPackages for the declaratively installed Haskell packages.
I think having a unified wrapping in ghc-wrapper and ghcWithPackages, as I'm trying to achieve, could make that transition transparent to the users later on.

So if it's fine with you, I would prepare and test the changes and then update the PR.
I will also restructure the Haskell package management to prepare for the inclusion of GHCJS and Haste. Most credit for that part will go to the people working on the integration of GHCJS. But I will also need it for Haste, which I'm about to finish packing.
What do you think?
