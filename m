From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init maintainers/scripts/update-hackage
Date: Mon, 27 May 2019 22:32:58 +0000
Message-ID: <62105.r242399344@nixpkgs.nixlore.dev>
In-Reply-To: <62105@nixpkgs.nixlore.dev>
References: <62105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62105#pullrequestreview-242399344
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oftentimes, I make changes in the `cabal2nix` repository that affect `hackage2nix` and thus land immediately in the generated updates that my cron job pushes daily into the `haskell-updates` branch, because that cron job runs with a checked-out copy of the `master` branch of `cabal2nix`. And oftentimes, I do not release an update to Hackage because the changes I made are important for `hackage2nix` but *not*  for `cabal2nix`. Therefore it's somewhat important that people who want to run `hackage2nix` themselves use the latest version from the git repo. If they are using the latest release of `cabal2nix`, then the outcome might be substantially different from the one that's found in Nixpkgs `master` already.

From perspective, adding this script to Nixpkgs feels like a bad idea.
