From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 22:46:08 +0000
Message-ID: <80224.rc384172994@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383914447@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383914447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384172994
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/build.nix b/pkgs/development/compilers/gambit/build.nix
> @@ -7,38 +7,50 @@ stdenv.mkDerivation rec {
> [...]
> -      #--enable-thread-system=posix    ## default when --enable-multiple-vms is on.
> -      #--enable-profile
> -      #--enable-coverage
> -      #--enable-inline-jumps
> -      #--enable-char-size=1" ; default is 4
> -    )
> -    ./configure ''${options[@]}
> +  postConfigure = ''

Yes, what @7c6f434c said - the default code for `configurePhase` runs `postConfigure`.  Setting `configurePhase` prevents it from running. https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L1002
