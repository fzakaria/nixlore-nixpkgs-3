From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] gxi: init at 0.5.5
Date: Mon, 18 Mar 2019 22:29:09 +0000
Message-ID: <57878.c474126034@nixpkgs.nixlore.dev>
In-Reply-To: <57878@nixpkgs.nixlore.dev>
References: <57878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57878#issuecomment-474126034
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This seems to have a duplicate "prefix", `result/nix/store/xxx..../bin/gxi` vs `result/bin/gxi`? I'm trying a build w/o setting DESTDIR to see if that fixes things, not sure.~~ (EDIT: sorry was using outdated info, this appears resolved now)

FWIW, previously: #48593 .
Which I was encouraged to make available elsewhere until xi was more "stable".
Accordingly, may want to check out my NUR repo: https://github.com/dtzWill/nur-packages/,
particularly: https://github.com/dtzWill/nur-packages/tree/master/pkgs/xi and especially https://github.com/dtzWill/nur-packages/blob/master/pkgs/xi/gxi/default.nix .

I would be happy to see this (and perhaps others) in nixpkgs proper, or otherwise improved and made available for folks to explore!

There might be better ways to approach this than what I did, but it does handle something I don't think is tackled here: rigging up the `xi-syntext` plugin so that syntax highlighting works out-of-the-box.
(You still need to select filetype from the drop-down, but it otherwise seems to work! Well, other than the unforgivable (:wink:) omission of highlight support for Nix files!

I haven't poked at this much recently (beyond automated updates), but offhand it might be better for gxi in particular to do something more like what you have done re:all-in-one to avoid mismatches between frontend and backend versions.  Although I forget if that's a concern :innocent:.
