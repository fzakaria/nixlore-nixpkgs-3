From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 09:22:35 +0000
Message-ID: <86459.r404512922@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#pullrequestreview-404512922
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jluttine I have mixed feelings now regarding this PR... I didn't mind it much in it's previous state where the only real change was to use `symlinkJoin` and to reuse font packages. Considering what I commented at the review, I think you have 3 options:

1. Close the PR (do nothing).
2. Revert it back to use `symlinkJoin` - in the form in which I approved it initially.
3. Write an even broader change that will make `nerdfonts` be an attribute set such as `pythonPackages`.

But, if you'll go with (3), you'll have to come up with a dictionary such as the one I wrote I don't like, and I doubt you'll find an elegant way to automate it's creation such as in https://github.com/NixOS/nixpkgs/pull/84979#issuecomment-612439962 .

Regarding the initial motivation for this PR:

> Previous implementation installed all selected fonts under the same store path and created a new store path for each different selection of fonts. Therefore, when making changes to fonts argument, a new path containing all the selected fonts was created. This causes unnecessary re-building of fonts and disk space usage.

I'm just curios, are you sharing these nerdfonts derivations between machines and selecting different but exclusive fonts between each of these machines? When I think about it, I don't even see the `symlinkJoin` implementation making a big difference for the average user. I mean if you just add a `nerdfonts.override` derivation in your [`fonts.fonts`](https://nixos.org/nixos/options.html#fonts.fonts) and leave it there..
