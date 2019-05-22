From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll: remove unnecessary patch, unbreak
Date: Wed, 22 May 2019 21:06:24 +0000
Message-ID: <61593.c494973171@nixpkgs.nixlore.dev>
In-Reply-To: <61593@nixpkgs.nixlore.dev>
References: <61593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61593#issuecomment-494973171
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with most of what @erictapen wrote, and especially the "thanks for all your work" part. I tripped over broken `hakyll` last night, made a PR and was notified about this one overnight.

I disagree that it's impossible to prove it works: I can at least tell people that running `nix-build -E '(import ./. { config.allowBroken = true; }).whatever` builds. It does seem like a sticky trap for packages, though: they get marked broken easily but it's not so easy to get them unmarked. #61536 , which unmarks the lattices package, which has been stuck for a week.

What's needed to get either this or my hakyll PR ( #61875 ) over the line?
