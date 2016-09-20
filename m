From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion3: groff -> mandoc & fix build
Date: Tue, 20 Sep 2016 17:22:36 +0000
Message-ID: <18746.c248370352@nixpkgs.nixlore.dev>
In-Reply-To: <18746@nixpkgs.nixlore.dev>
References: <18746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18746#issuecomment-248370352
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Besides db and man-db, groff also depends on itself (https://hydra.nixos.org/build/40591698#tabs-build-deps).

More importantly, let say I fail and mandoc doesn't cover the base system: By removing groff from all those packages, we're avoiding recompiling them when groff \ systemd \ perl updates.

That is, worse case scenario is still a win-win. And a few month from now, upstream should cover a standalone apropos so that's man-db and db as well...

Btw, it's too early to say and I don't want to speculate, but it's possible we won't even need mandoc for the manuals using https://github.com/NixOS/nixpkgs/pull/18714. There's also a valid case for just duplicating the mandoc package under a different name for just the recompilation considering groff's self dependency and size... But again, this is all too early to say so I just want to get some things done now.
