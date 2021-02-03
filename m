From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Wed, 03 Feb 2021 10:55:23 +0000
Message-ID: <75866.rc569317738@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r569317738
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -24,7 +26,7 @@ in mkDerivation rec {
>      libGLU libXmu qtbase qttools qtwebkit
>    ] ++ (with pythonPackages; [
>      matplotlib pycollada shiboken2 pyside2 pyside2-tools pivy python boost
> -  ]);
> +  ]) ++ stdenv.lib.optionals spaceNavSupport [libspnav qtx11extras];

```suggestion
  ]) ++ lib.optionals spaceNavSupport [libspnav qtx11extras];
```
