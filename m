From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Sat, 09 Sep 2017 18:21:28 +0000
Message-ID: <29039.rc137932170@nixpkgs.nixlore.dev>
In-Reply-To: <29039.patch.f8a18cd4cf2e@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev> <29039.patch.f8a18cd4cf2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#discussion_r137932170
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Cython/default.nix b/pkgs/development/python-modules/Cython/default.nix
> @@ -30,10 +30,12 @@ buildPythonPackage rec {
> [...]
> -  buildInputs = [ glibcLocales pkgconfig gdb ];
> -  # For testing
> -  nativeBuildInputs = [ numpy ncurses ];
> -
> +  nativeBuildInputs = [
> +    pkgconfig
> +    # For testing
> +    numpy ncurses

Do these actually need to be native?
