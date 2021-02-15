From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Mon, 15 Feb 2021 21:26:35 +0000
Message-ID: <75866.rc576429926@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.455cb9f91384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r576429926
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -34,7 +35,7 @@ in mkDerivation rec {
>      matplotlib pycollada shiboken2 pyside2 pyside2-tools pivy python boost
>      GitPython # for addon manager
>      scipy pyyaml # (at least for) PyrateWorkbench
> -  ]);
> +  ]) ++ lib.optionals spaceNavSupport [libspnav qtx11extras];

```suggestion
  ]) ++ lib.optionals spaceNavSupport [ libspnav qtx11extras ];
```
