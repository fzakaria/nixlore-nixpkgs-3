From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: Fix compile issues
Date: Mon, 07 May 2018 16:10:30 +0000
Message-ID: <40113.c387116587@nixpkgs.nixlore.dev>
In-Reply-To: <40113@nixpkgs.nixlore.dev>
References: <40113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40113#issuecomment-387116587
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 in the future, please don't merge these changes so hastily. This change bumped Tamarin from what was effectively a version of 1.3.1 (actually the `1.4.0` version upstream, though, since the version is bumped immediately after every release, meaning they were basically the same at the time) to a prerelease version of 1.4.0, using a commit from a few days ago.

It was not simply a compilation fix, but effectively a major change including months of code differences. This should have been reflected with a version number change, at minimum, which I would have held off merging based on since it left it at 1.3.1.

The real fix for #40078 (most likely, I'm guessing -- I haven't looked closely) would have been to adjust the Haskell dependencies to be more constrained; we likely need to be a bit more strict and fix some version numbers more tightly. (Tamarin is more of an end-user application than a Haskell development library, so fixing version/compiler numbers independently of whatever is tracked-by-default in `haskellPackages` is OK, IMO.)

However, Tamarin Prover 1.4.0 was released today, and I have a patch that bumps it to a proper released tag with the proper `version` attribute set, so this is not a huge issue. Please double check major code-bumps like this next time if you would, though; simply comparing the two upstream sha256 revisions would have shown a delta of ~3 months of changes. Much appreciated.

(Also, in this particular case, the Tamarin developers are very active about reaching out to downstream maintainers and helping them upon every release, so updates for Tamarin should be relatively on-time anyway, I hope!)

@wchresta Thank you for the change! If something else needs to be fixed, please CC me on a ticket and I'll try to get to it. In the future, for changes that fix build failures, please let me know if you plan to advance the version "away" from the released one; ideally stable application versions should only require minimal patching to keep working vs big upgrades. Sometimes that's not possible though
