From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New Haskell package: yesod-newsfeed
Date: Mon, 05 Jan 2015 11:51:10 +0000
Message-ID: <5584.c68698467@nixpkgs.nixlore.dev>
In-Reply-To: <5584@nixpkgs.nixlore.dev>
References: <5584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5584#issuecomment-68698467
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When you add a new package, running a local build to test it is sufficient. Updating existing packages is trickier, because the update might affect other packages that pull in the new version as a dependency, so more extensive tests would be required for that case to be sure it's safe to update.

The Travis-CI builds fail at will are almost useless for non-trivial changes (or even trivial ones such as yours). It's probably best to ignore the Travis builds. It's fine if those builds succeed, but failures mean nothing.
