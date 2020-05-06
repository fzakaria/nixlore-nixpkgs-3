From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enhanced support for Gerbil, Gambit
Date: Wed, 06 May 2020 18:44:39 +0000
Message-ID: <86843.c624822691@nixpkgs.nixlore.dev>
In-Reply-To: <86843@nixpkgs.nixlore.dev>
References: <86843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86843#issuecomment-624822691
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    Am I doing the right thing when registering the packages in all-packages?

Mostly. I doubt it makes sense to give a top-level name to `gerbilPackage` function.

> Should the gerbilPackages be defined in their own file rather than in gerbil-support.nix ?

i think it doesn't matter at that size. With more packages new considerations might arise.

>    For gerbil libraries, at the moment, I only intend to import "unstable" versions from git, to work with gerbil-unstable. Instead of gerbilPackages.gerbil-utils-unstable, should it be gerbilPackage_unstable.gerbil-utils or something?

In principle, the first sounds like «unstable _library_ code» and the second like «stable library code running on unstable Gerbil». Not sure which is a closer description of the situation. 

Is there a plan for stable-Gerbil-using library packages in the foreseeable future?

 >   If I want to later provide some kind of wrapper in NixOS that export a `GERBIL_LOADPATH` and/or `NIX_GERBIL_LOADPATH` for all configured libraries, how do I do that? What about registering libraries for those in `~/.nix-profile vs /nix/var/nix/profiles vs /run/current-system/sw` ? Just export `GERBIL_LOADPATH=~/.nix-profile/gerbil/lib:/nix/var/nix/profiles/gerbil/lib:/run/current-system/sw/gerbil/lib` ? Should I create an option to enable this environment variable?

Hmmm. I have a feeling that we generally claim that installing libraries into profiles does not work and it is not expected to work, one uses nix-shell (that runs `setup-hook`). So you probably need to define `setup-hook` that adds the Gerbil libraries from the build inputs to the environment variables (which is also needed for Gerbil packages to depend on each other). Then the recommended way of using libraries in an interactive shell would be nix-shell.

As someone who has stopped using NixOS mainline (and never used `nix-env -iA` much), I would prefer not to merge a NixOS change going against the recommended practices as I understand them.

>    Do I really need to put the version updates in a different commit than the gerbil-utils creation? Since the gerbil-utils creation is linked to all the nix code changes, is it OK if I put that one with them, and otherwise put the v0.16 update in its own earlier PR?

I think updating + creating the infrastructure in one commit, then adding the utils package in the next one is the closest to what people consider best practices here. In this specific case I don't care enough to actually enforce that it should be more than one commit.
