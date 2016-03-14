From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: simplify packaging
Date: Mon, 14 Mar 2016 14:32:00 +0000
Message-ID: <13848.c196334744@nixpkgs.nixlore.dev>
In-Reply-To: <13848@nixpkgs.nixlore.dev>
References: <13848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13848#issuecomment-196334744
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra hmm good question:

Comparison of closure sizes with `nix-store -qR $(which curl) | xargs du -s | awk '{ sum += $1; } END { print sum "K"; }'` after installing each of these in my profile:
- nixos-unstable.curlFull: 387244K
- curl-cleanup.curl: 387592K # formerly curlFull
- nixos-unstable.curl: 56384K
- curl-cleanup.curlMinimal: 54868K # formerly curl

There are a lot of packages depending on `curl` (see the Travis build).

I was hoping to rename the package because as a user I will reach for nixos.curl by default but I understand if this doesn't make sense because of the closure size. I am starting to think that it might make sense to change the classification of derivations instead. There are derivations that are designed to be installed by users, are fully-featured and try to avoid name clashes by classifying things FHS-style, and there are the ones that are used as dependencies by other derivations, or are only executed standalone as a service. Those might have a different set of compilation options and also often dump everything in the $out root. What do you think ?

@vcunat how many packages until it's considered a mass rebuild ?
