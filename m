From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc modules: use specific commit to fetch patches
Date: Mon, 07 Oct 2019 08:08:03 +0000
Message-ID: <70546.c538885854@nixpkgs.nixlore.dev>
In-Reply-To: <70546@nixpkgs.nixlore.dev>
References: <70546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70546#issuecomment-538885854
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please target these kind of changes to the `haskell-updates` branch. Oftentimes, that branch has various updates and if you bypass it, committing directly to `master`, then you'll create merge conflicts for `haskell-updates`, which in turn breaks the automatic tooling that's partially responsible for maintaining those updates.

Also, when patches from head.hackage disappear, then the reason is that they have become *unnecessary*, i.e. because a new version of the package in question has come out. The right response in that situation is to drop the override from Nixpkgs enturely and to use the proper solution, like, update the version of the package that didn't work before.
