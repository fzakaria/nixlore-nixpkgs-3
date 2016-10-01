From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Scidavis
Date: Sat, 01 Oct 2016 14:36:12 +0000
Message-ID: <17978.rc81451152@nixpkgs.nixlore.dev>
In-Reply-To: <17978.patch.12a39a787a10@nixpkgs.nixlore.dev>
References: <17978@nixpkgs.nixlore.dev> <17978.patch.12a39a787a10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17978#discussion_r81451152
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/scidavis/default.nix b/pkgs/applications/science/math/scidavis/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  installFlags = "INSTALL_ROOT=$(out)";
> +
> +  postInstall = "mv $out/usr/* $out";
> +
> +  buildInputs = [
> +     qwt gsl muparser qt4 zlib qmake4Hook qwtPlot3D
> +     python2Packages.python python2Packages.sip python2Packages.pyqt4 #Support for python

I suggest you use `python.withPackages` to create a Python env where all modules can be found
