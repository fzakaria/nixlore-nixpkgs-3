From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zoneminder: Path Fix
Date: Wed, 29 Apr 2020 00:31:55 +0000
Message-ID: <83261.rc417005240@nixpkgs.nixlore.dev>
In-Reply-To: <83261.rc397569895@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev> <83261.rc397569895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261#discussion_r417005240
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

Please amend the PR to include the note - this will be good to go then.
