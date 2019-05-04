From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:38:13 +0000
Message-ID: <60198.rc280985643@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.b85ccbac5473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280985643
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtk/default.nix b/pkgs/development/python-modules/pygtk/default.nix
> @@ -50,6 +48,20 @@ buildPythonPackage rec {
>      rm $out/bin/pygtk-codegen-2.0
>      ln -s ${pygobject2}/bin/pygobject-codegen-2.0  $out/bin/pygtk-codegen-2.0
>      ln -s ${pygobject2}/lib/${python.libPrefix}/site-packages/pygobject-${pygobject2.version}.pth \
> -                  $out/lib/${python.libPrefix}/site-packages/${name}.pth
> +                  $out/lib/${python.libPrefix}/site-packages/${pname}-${version}.pth
>    '';
> +
> +  meta = with stdenv.lib; {

Am I seeing double :laughing:
