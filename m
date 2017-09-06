From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Wed, 06 Sep 2017 04:00:17 +0000
Message-ID: <29039.c327367954@nixpkgs.nixlore.dev>
In-Reply-To: <29039@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#issuecomment-327367954
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree for the reasons I said above. To elaborate, large refactors that churn a lot of code but are highly unlikely to break anything are best done before releases, so later cherry-picks from master to stable do work. It would be ideal to do this before the fork-off for ease and simpler history, but I don't mind the extra work recreating this on master, and there's many other things already making the history complex.

Additionally, it is likely this will be needed for https://github.com/NixOS/nixpkgs/pull/26805. I have talked extensively with our release managers, @globin and @fpletz on landing that by 17.09---while there is a still a fair amount of code motion, build-time breakage will be easy to detect and run-time breakage is highly unlikely as no versions are changing.
