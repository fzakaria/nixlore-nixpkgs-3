From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysemy-plugin: fix tests
Date: Sat, 26 Oct 2019 08:07:48 +0000
Message-ID: <71967.c546581059@nixpkgs.nixlore.dev>
In-Reply-To: <71967@nixpkgs.nixlore.dev>
References: <71967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71967#issuecomment-546581059
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sevanspowell, 

> The PR diff from github applies to the polysemy project as a whole, but the polysemy-plugin.src only contains the plugin part. As a result the diff is weird and I couldn't get the right fetchpatch setting to make it work.

The problem appears to be that the patch containts another directory hierarchy "polysemy-plugin/" that does not exist, obviously, in the checked-out Hackage tarball. There's multiple ways of fixing that, but the easiest one is probably to post-process the patch with `stripLen`:

    polysemy-plugin = appendPatch (addSetupDepend super.polysemy-plugin self.cabal-doctest) (pkgs.fetchpatch {
      url = "https://github.com/polysemy-research/polysemy/pull/265.patch";
      sha256 = "19237js70chq84w7vqgvj49n6bs9lp95k13ia3xzbr1r9yyrfkhq";
      stripLen = 1;
    });

Check out `pkgs/build-support/fetchpatch/default.nix` if you have a minute, there are many cool features that messing with patches before application. Once feature I've sometimes needed is the ability to drop certain files from the patch.

> Manually altered "hackage-packages.nix" to make sure "cabal-doctest" was in the "testToolDepends" of the derivation, is there another way to do this?

See the `addSetupDepend super.polysemy-plugin self.cabal-doctest` bit in the snippet above.
