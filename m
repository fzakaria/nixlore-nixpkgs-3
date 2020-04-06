From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Mon, 06 Apr 2020 06:51:33 +0000
Message-ID: <84362.rc403863966@nixpkgs.nixlore.dev>
In-Reply-To: <84362.rc403724968@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.rc403724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r403863966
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

I see your point. We should indeed not make options for everything. The issue at least with `overrideAttrs` (and worse, `overrideDerivation`) is that overriding attributes may not always work as intended. It is this issue, not being able to tell whether it works or not without inspecting how `buildPython*` works, which is why I say, do not use `overrideAttrs`. 

Now, in this case it indeed would work fine because neither `buildPython*` nor `stdenv.mkDerivation` does anything with this specific variable. But, if this is deemed something that you want to offer that should work, I'd argue it should be part of the function interface where it is created. Does it happen often people create variables like these so they can override it later?
