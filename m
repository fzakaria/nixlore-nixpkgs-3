From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Mon, 06 Apr 2020 21:20:21 +0000
Message-ID: <84362.rc404395311@nixpkgs.nixlore.dev>
In-Reply-To: <84362.rc403724968@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.rc403724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r404395311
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

> But, if this is deemed something that you want to offer that should work, I'd argue it should be part of the function interface where it is created.

I'm having trouble understanding you here. Could you, maybe, rephrase?

> Does it happen often people create variables like these so they can override it later?

People, who use overrides, will likely be able to quickly learn which kinds of expressions are easy to override and which are not. Once they have learned the good patterns, they will employ them for their contributions to nixpkgs. When I review PR's, I make suggestions based on my experience doing overrides to improve this aspect. Of course, there are many contributions out there that go against my "best practice", but that doesn't immediately invalidate my effort. And, yes, I saw there are few other people that do put `$variables` in their phase overrides.
