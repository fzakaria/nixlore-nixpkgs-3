From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.matplotlib: 3.1.3 -> 3.2.1, and various cleanups
Date: Sun, 05 Apr 2020 20:10:47 +0000
Message-ID: <84362.rc403750857@nixpkgs.nixlore.dev>
In-Reply-To: <84362.rc403724968@nixpkgs.nixlore.dev>
References: <84362@nixpkgs.nixlore.dev> <84362.rc403724968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84362#discussion_r403750857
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

@FRidh We certainly should not try to maintain options for every case, and, in fact, we don't even provide options for most common overrides, otherwise we would have functions defined like `{ stdenv, pname ? "matplotlib", version ? "2.3.1", src ? fetchurl { ... }, ... }:`. I thought, the accepted solution to this was that we are not standing in the way of the "low-level" plumbing and thus users can still override `src`. And I was sticking with this approach to defining my derivations and suggesting it when reviewing other PR's. This is the first time I hear that `overrideAttrs` should be avoided, because we don't really need overhead of `overrideDerivation` or `overridePythonAttrs` or a higher level functions in this particular case.

Just in case, I will try to present my original point again. If I have a derivation:
```nix
let
  foo = ./bar;
in
stdenv.mkDerivation {
  fooPhase = ''
    # ...
    cp ${foo} foo
    # ...
  '';
}
```
I am unable to do a lot of things, like easily access the value of `foo` (unless I use `<nixpkgs/path/to/bar>`, which is not overlay-friendly), or easily exchange it for something else (for example I'm not even sure if `builtins.replaceStrings` will discard the context of old value of `foo`). This is what we loose when we do it this way, but what do we gain for that?
