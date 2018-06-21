From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Lib-prefixed to multioutput: ffado
Date: Thu, 21 Jun 2018 03:31:47 +0000
Message-ID: <42294.rc197001791@nixpkgs.nixlore.dev>
In-Reply-To: <42294.rc196968379@nixpkgs.nixlore.dev>
References: <42294@nixpkgs.nixlore.dev> <42294.rc196968379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42294#discussion_r197001791
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
> @@ -62,25 +73,15 @@ stdenv.mkDerivation rec {
> [...]
> -  installPhase = if libOnly then ''
> -    scons PREFIX=$TMPDIR UDEVDIR=$TMPDIR \
> -      LIBDIR=$out/lib INCLUDEDIR=$out/include install
> -  '' else ''
> -    scons PREFIX=$out PYPKGDIR=$PYDIR UDEVDIR=$out/lib/udev/rules.d install
> -  '' + stdenv.lib.optionalString (optPyqt4 != null && optPythonDBus != null) ''
> +  installPhase = ''
> +    scons ${SCONS_OPTIONS} ${if mixerOnly then "${BINDIR} ${PYDIR}" else "install"}

IDK other legal way to bypass library build, when we build only mixer. `scons $out/lib/python $out/bin` force installing only needed stuff.
