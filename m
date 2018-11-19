From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Mon, 19 Nov 2018 22:03:41 +0000
Message-ID: <50741.rc234798812@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234740356@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234740356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234798812
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/unstable.nix b/pkgs/development/compilers/gambit/unstable.nix
> @@ -1,12 +1,13 @@
> [...]
> -# git-version = "4.9.0";
> -  SRC = fetchgit {
> -    url = "https://github.com/feeley/gambit.git";
> -    rev = "7cdc7e7b9194b2c088c0667efaf7686a4ffd0d8a";
> -    sha256 = "06mmi8jkinihfirz4gjfw2lhxhskiqf3d47sihzx10r60asyqcxg";
> +  version = "unstable-2018-11-16";
> +# git-version = "4.9.1";
> +  SRC = fetchFromGitHub {

The reason I use `SRC` instead of `src` is that I failed to find the proper syntax in `build.nix` for the `std.mkDerivation` to use the `src` from the environment. I have:
```
{ stdenv, …, SRC } :
std.mkDerivation rec {
   src = SRC;
…}
```
If I tried to use `src = src;` then the `rec` understands that as an attempt to circularly define `src` as itself.
