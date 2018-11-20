From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update gambit and gerbil to new upstream releases
Date: Tue, 20 Nov 2018 00:16:38 +0000
Message-ID: <50741.rc234829886@nixpkgs.nixlore.dev>
In-Reply-To: <50741.rc234741815@nixpkgs.nixlore.dev>
References: <50741@nixpkgs.nixlore.dev> <50741.rc234741815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50741#discussion_r234829886
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gambit/bootstrap.nix b/pkgs/development/compilers/gambit/bootstrap.nix
> @@ -1,16 +1,16 @@
> [...]
> -    url    = "http://www.iro.umontreal.ca/~gambit/download/gambit/v4.8/source/gambit-${tarball_version}-devel.tgz";
> -    sha256 = "b7f86c794711792ca556ce41f8bc7043dffc395c01bb6d8d119bc2f454f89fbf";
> +    url    = "http://www.iro.umontreal.ca/~gambit/download/gambit/v4.9/source/gambit-${tarball_version}-devel.tgz";
> +    sha256 = "10kzv568gimp9nzh5xw0h01vw50wi68z3awfp9ibqrpq2l0n7mw7";
>    };
>  
> -  buildInputs = [ autoconf ];
> +  buildInputs = [ autoconf git ];

For the bootstrap image, I use the recommended upstream tarball, that contains a `.git` directory and requires the `git` executable.

I could use `fetchgit` or `fetchFromGitHub` instead if you believe that's a better approach, and then remove the dependency on `git`.
