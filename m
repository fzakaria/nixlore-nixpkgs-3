From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 11:08:15 +0000
Message-ID: <45044.rc210236686@nixpkgs.nixlore.dev>
In-Reply-To: <45044.patch.984e0e8c1dcf@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev> <45044.patch.984e0e8c1dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#discussion_r210236686
X-GitHub-Login: timokau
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

What does this achieve?
