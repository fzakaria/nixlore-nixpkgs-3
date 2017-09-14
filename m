From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] treewide: Properly depend on autoreconfHook and pkg-config
Date: Thu, 14 Sep 2017 17:29:39 +0000
Message-ID: <29039.rc138959714@nixpkgs.nixlore.dev>
In-Reply-To: <29039.rc137932170@nixpkgs.nixlore.dev>
References: <29039@nixpkgs.nixlore.dev> <29039.rc137932170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29039#discussion_r138959714
X-GitHub-Login: Ericson2314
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

Yeah it did. @FRidh I agree it looks weird, but probably better to fix separately. Because this one is so big, I want to keep it boring.
