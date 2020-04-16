From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Thu, 16 Apr 2020 17:30:10 +0000
Message-ID: <83261.rc409728762@nixpkgs.nixlore.dev>
In-Reply-To: <83261.rc397569895@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev> <83261.rc397569895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#discussion_r409728762
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
> @@ -115,7 +115,8 @@ in stdenv.mkDerivation rec {
>  
>      for f in misc/*.policy.in \
>               scripts/*.pl* \
> -             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in ; do
> +             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in \
> +             scripts/ZoneMinder/lib/ZoneMinder/Event.pm; do

When I initially packaged zoneminder, there were tons of replacement warnings as it was easier to simply loop through all the files that might need fixing and fix up all the paths that had to be replaced somewhere because there soooo many and having to manually specify it for each file was a royal pain. The ZM code base is just a mess.

I suggest sticking a big fat disclaimer in there about that and simply accept the warnings.

Then again, I'm also hoping that somebody will maintain ZM as I'm not using it any more.
