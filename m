From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dogtail: fix sniff
Date: Fri, 23 Aug 2019 15:37:22 +0000
Message-ID: <67352.rc317189293@nixpkgs.nixlore.dev>
In-Reply-To: <67352.patch.ac9d14c5ff41@nixpkgs.nixlore.dev>
References: <67352@nixpkgs.nixlore.dev> <67352.patch.ac9d14c5ff41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67352#discussion_r317189293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
> @@ -32,8 +37,9 @@ buildPythonPackage rec {
>      ./nix-support.patch
>    ];
>  
> -  nativeBuildInputs = [ gobject-introspection dbus xvfb_run ]; # for setup hooks
> -  propagatedBuildInputs = [ at-spi2-core gtk3 pygobject3 pyatspi pycairo ];
> +  nativeBuildInputs = [ gobject-introspection dbus xvfb_run wrapGAppsHook ]; # for setup hooks
> +  propagatedBuildInputs = [ at-spi2-core gtk3 pygobject3 pyatspi pycairo pango.out librsvg ];

Do we still need `pango.out` and `librsvg`?
