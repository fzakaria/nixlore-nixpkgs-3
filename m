From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] sage: Add darwin support
Date: Mon, 20 Aug 2018 19:15:46 +0000
Message-ID: <45364.rc211377050@nixpkgs.nixlore.dev>
In-Reply-To: <45364.rc211179033@nixpkgs.nixlore.dev>
References: <45364@nixpkgs.nixlore.dev> <45364.rc211179033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45364#discussion_r211377050
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -91,7 +91,8 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      ## xcas is buildable on darwin but there are specific instructions I could
>      ## not test
> -    platforms = platforms.linux;
> +    ## ^^ not sure what this means

OSX is supported as per https://www-fourier.ujf-grenoble.fr/~parisse/giac_compile.html
but the compilation process is said to be different: quote:
> Notes for compilation on Mac OS X. For recent versions of giac (>=0.9.x) on Mac OS X.6 run the script mkosx.

So I thought the derivation would not work as such on osx and would require more work.
