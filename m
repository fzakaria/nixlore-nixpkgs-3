From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Wed, 21 May 2014 10:52:44 +0000
Message-ID: <2447.c43740303@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-43740303
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, a good solution would be to make Nix packages that require certain environment variables set to function properly install `$out/etc/profile.d/FOO.{sh,csh}` files that provide good defaults. Then users could source those settings from `~/.nix-profile/etc/profile.d/*` as part of their `~/.bashrc`, etc.

Another solution might be to make the part of NixOS that generates this stuff for `/etc/profile` work on non-NixOS systems. This kind of "user-level NixOS" has been discussed (and attempted) before, but I don't think anyone actually managed to pull it off satisfactorily.
