From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.gi-pangocairo fails to build
Date: Sun, 05 Feb 2017 17:17:04 +0000
Message-ID: <21993.c277533723@nixpkgs.nixlore.dev>
In-Reply-To: <21993@nixpkgs.nixlore.dev>
References: <21993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21993#issuecomment-277533723
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @peti . I tried doing this:
```haskell
giPangoCairoPhaseOverrides :: Derivation -> Derivation
giPangoCairoPhaseOverrides = set phaseOverrides txt
  . over (libraryDepends . pkgconfig) (Set.union (pkgs pkgConfigs))
  where
    pkgConfigs = [ "pango", "cairo", "gobjectIntrospection" ]
    gir = [ "pango.dev" ]
    txt = unlines [ "preConfigure = ''" ++ exportGirSearchPath gir ++ "'';"
                  , "preCompileBuildDriver = ''"
                  , "  PKG_CONFIG_PATH+=\":${pango.dev}/lib/pkgconfig:${cairo.dev}/lib/pkgconfig\""
                  , "  setupCompileFlags+=\" $(pkg-config --libs pangocairo cairo-gobject)\""
                  , "'';"
                  ]
```
But the problem I have is that in the resulting nix `pango` and `cairo` refer to the haskell packages, not to `pkgs.pango` and `pkgs.cairo`. Do you know how to fix that?
