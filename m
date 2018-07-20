From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk-doc: support python3
Date: Fri, 20 Jul 2018 09:03:19 +0000
Message-ID: <43838.rc203981055@nixpkgs.nixlore.dev>
In-Reply-To: <43838.patch.dddac8b684b9@nixpkgs.nixlore.dev>
References: <43838@nixpkgs.nixlore.dev> <43838.patch.dddac8b684b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43838#discussion_r203981055
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    # Make six available for binaries, python.withPackages creates a wrapper
>    # but scripts are not allowed in shebangs so we link it into sys.path.
>    postInstall = ''
> -    ln -s ${python.pkgs.six}/lib/python2.7/site-packages/* $out/share/gtk-doc/python/
> +    ln -s ${python.pkgs.six}/lib/python${python.majorVersion}/site-packages/* $out/share/gtk-doc/python/

use `${python.sitePackages}`
