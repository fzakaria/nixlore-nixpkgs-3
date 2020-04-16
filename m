From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Thu, 16 Apr 2020 06:49:47 +0000
Message-ID: <84362.rc409320086@nixpkgs.nixlore.dev>
In-Reply-To: <84362.rc403724968@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.rc403724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r409320086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
> @@ -20,36 +19,35 @@ assert enableTk -> (tcl != null)
> [...]
> -    ++ stdenv.lib.optional (pythonOlder "3.3") backports_functools_lru_cache
>      ++ stdenv.lib.optionals enableGtk3 [ cairo pycairo gtk3 gobject-introspection pygobject3 ]
>      ++ stdenv.lib.optionals enableTk [ tcl tk tkinter libX11 ]
>      ++ stdenv.lib.optionals enableQt [ pyqt5 ];
>  
> -  patches =
> -    [ ./basedirlist.patch ];
> +  setup_cfg = ./setup.cfg;

I thought I had replied but apparently not. 

> I'm having trouble understanding you here. Could you, maybe, rephrase?

The `$setup_cfg` variable is specific to `matplotlib`, not to `stdenv.mkDerivation` or `buildPythonPackage`. Put differently, it's a parameter of the `matplotlib` builder, and not of `stdenv.mkDerivation` or `buildPythonPackage`.
