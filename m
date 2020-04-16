From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Thu, 16 Apr 2020 17:13:35 +0000
Message-ID: <84362.rc409718361@nixpkgs.nixlore.dev>
In-Reply-To: <84362.rc403724968@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.rc403724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r409718361
X-GitHub-Login: veprbl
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

Ok, now I see what the point was.

The `setup_cfg` is not a part of an interface, but a part of implementation, just like `XDG_RUNTIME_DIR`. But we want the implementation to be conviniently overridable when we do "crazy" things (like build on a system without /tmp, or adding more stuff to setup_cfg).
