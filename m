From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zn_poly: init at 0.9
Date: Sun, 22 Apr 2018 17:56:31 +0000
Message-ID: <38805.rc183245306@nixpkgs.nixlore.dev>
In-Reply-To: <38805.rc182818623@nixpkgs.nixlore.dev>
References: <38805@nixpkgs.nixlore.dev> <38805.rc182818623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38805#discussion_r183245306
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/zn_poly/default.nix b/pkgs/development/libraries/science/math/zn_poly/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nativeBuildInputs = [
> +    python2 # needed by ./configure to create the makefile
> +  ];
> +
> +  # Tuning (either autotuning or with hand-written paramters) is possible
> +  # but not implemented here.
> +  # It seems buggy anyways (see homepage).
> +  buildFlags = "all libzn_poly.so";

Yes its needed, its not included in `all`.

I just checked and gentoo and the sage package both special-case darwin with `libzn_poly.dylib`. Neither has a special case for windows, although sage supports windows as far as I know.

I'll add the darwin special case, but I cannot test it.
