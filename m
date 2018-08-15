From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 13:50:45 +0000
Message-ID: <45044.rc210274694@nixpkgs.nixlore.dev>
In-Reply-To: <45044.rc210236686@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev> <45044.rc210236686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#discussion_r210274694
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/physics/rivet/default.nix b/pkgs/development/libraries/physics/rivet/default.nix
> @@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
>    propagatedBuildInputs = [ fastjet ghostscript gsl yoda ];
>  
>    preConfigure = ''
> +    substituteInPlace analyses/Makefile.in \
> +      --replace "!(tmp)" ""

I don't know. This "!(tmp)" piece was inserted by upstream into the tarball release and it is not present in the official repository, it also breaks the build.
