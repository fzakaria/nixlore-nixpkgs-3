From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Tue, 20 Nov 2018 00:21:18 +0000
Message-ID: <50741.rc234830734@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234739868@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234739868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234830734
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/unstable.nix b/pkgs/development/compilers/gambit/unstable.nix
> @@ -1,12 +1,13 @@
> [...]
> -    rev = "7cdc7e7b9194b2c088c0667efaf7686a4ffd0d8a";
> -    sha256 = "06mmi8jkinihfirz4gjfw2lhxhskiqf3d47sihzx10r60asyqcxg";
> +  version = "unstable-2018-11-16";
> +# git-version = "4.9.1";
> +  SRC = fetchFromGitHub {
> +    owner = "feeley";
> +    repo = "gambit";
> +    rev = "79f5bf774e89c1220bece667598877821ca94b7c";

It's generated automatically by an update script that tracks the git branch `master`. I just re-ran it and already now there is no simple version number usable the way you suggest.
