From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lcalc: init at 1.23
Date: Fri, 13 Apr 2018 21:04:43 +0000
Message-ID: <38796.rc181509887@nixpkgs.nixlore.dev>
In-Reply-To: <38796.rc181151676@nixpkgs.nixlore.dev>
References: <38796@nixpkgs.nixlore.dev> <38796.rc181151676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38796#discussion_r181509887
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchurl {
> +    # original at http://oto.math.uwaterloo.ca/~mrubinst/L_function_public/CODE/L-${version}.tar.gz, no longer available
> +    # "newer" version at google code https://code.google.com/archive/p/l-calc/source/default/source
> +    url = "http://mirrors.mit.edu/sage/spkg/upstream/lcalc/lcalc-${version}.tar.bz2";
> +    sha256 = "1c6dsdshgxhqppjxvxhp8yhpxaqvnz3d1mlh26r571gkq8z2bm43";
> +  };
> +
> +  preConfigure = "cd src";

The patches assume to be in the `lcalc-${version}` directory. Using source root, it'd be necessary to

- hard code the name of that directory (it would be way nicer if the standard `unpackPhase` would rename that directory to a standardized name, like `source`)
- add `stripLen` or however that option was called to all patches

I think its nicer the way it is.
