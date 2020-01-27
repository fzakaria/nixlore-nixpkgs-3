From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.bustle: fix building on Hydra
Date: Mon, 27 Jan 2020 01:55:12 +0000
Message-ID: <78559.c578568527@nixpkgs.nixlore.dev>
In-Reply-To: <78559@nixpkgs.nixlore.dev>
References: <78559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78559#issuecomment-578568527
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should not it be okay to merge this to master and then possibly merge master to haskell-updates since this is just overrides change?

The way the Haskell stuff works in nixpkgs is that updates to the files in `pkgs/development/haskell-modules` generally go to the `haskell-updates` branch.

Once a week, @peti cleans up the branch, makes sure nothing too major has stopped working, and merges `haskell-updates` into `master`. (He usually does it live if you're interested in watching: https://discourse.nixos.org/t/please-join-the-new-weekly-haskell-updates-video-livestream/4420)

Cleaning up the `haskell-updates` branch can be quite an annoying process, so we try to make it as easy as possible for him.  By putting all the haskell-related changes on `haskell-updates`, we can make sure there are no merge conflicts when the `haskell-updates` branch merges back into `master`.

So while it would be possible to merge this into `master` (and then into `haskell-updates`), I'd prefer not to create an extra step that @peti has to remember to do.
