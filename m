From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] octave: Use qt5 and other improvements
Date: Tue, 18 Feb 2020 17:06:36 +0000
Message-ID: <79864.rc380810723@nixpkgs.nixlore.dev>
In-Reply-To: <79864.rc380787920@nixpkgs.nixlore.dev>
References: <79864@nixpkgs.nixlore.dev> <79864.rc380787920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79864#discussion_r380810723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9210,24 +9210,66 @@ in
> [...]
> -    graphicsmagick = null;
> -    llvm = null;
> -    hdf5 = null;
> -    glpk = null;
> -    suitesparse = null;
> -    jdk = null;
> +    python = python3;
> +    sundials = sundials_2;

That's just my taste on how to use specific versions when defining packages. The idea is that in the future, when sundials 5 support will finally land in octave, the diff will be cleaner on octave's `default.nix`.

A similar idea goes for `python` dependencies - when in the future `python3` will be the default, we'll need to update mostly `all-packages.nix` and not all the different files in which `python3` is used while it could be replaced with just `python`. It's easier to spot packages that don't support a latest version of a software and be aware of that when this version specification is done in `all-packages.nix`.

That's just my opinion so I wouldn't mind changing this bits here. I hope you are satisfied with the more significant changes I made.
