From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update Gambit and Gerbil, fix #78921
Date: Tue, 25 Feb 2020 21:54:31 +0000
Message-ID: <80224.rc384149618@nixpkgs.nixlore.dev>
In-Reply-To: <80224.rc383914447@nixpkgs.nixlore.dev>
References: <80224@nixpkgs.nixlore.dev> <80224.rc383914447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80224#discussion_r384149618
X-GitHub-Login: fare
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

Not sure what you mean. The build recipe works for me and for the borg. What "does not run"?
