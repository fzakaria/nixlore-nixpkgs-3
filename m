From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Mon, 25 Oct 2021 21:40:41 +0000
Message-ID: <67422.c951354038@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-951354038
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am bummed that this never merged; it would have been a nice solution for composable Python overrides.

@mikepurvis `pythonPackages` now uses `lib.makeScopeWithSplicing`, a variant of `lib.makeScope` that supports splicing properly. Override via `.overrideScope`. I currently use the following Nixpkgs overlay to overlay all Python interpreters at once via `pkgsFinal: pkgsPrev: { pythonInterpreters = pkgsPrev.pythonInterpreters.overrideScope (pyFinal: pyPrev: …); }`:

```nix
let
  inherit (builtins) hasAttr listToAttrs map;

  flow = f: g: x: g (f x);

  mapAttr = name: f: set: set // { ${name} = f set.${name}; };
  mapAttrOr = name: f: nul: set: if hasAttr name set then mapAttr name f set else nul;
  mapAttrOrElse = name: f: nulF: set: mapAttrOr name f (nulF name set) set;

  isOverridable = hasAttr "override";
  isScope = hasAttr "overrideScope";
in
pkgsFinal: pkgsPrev: let
  inherit (pkgsFinal.lib) composeExtensions makeOverridable;
  attachScope = f: genFinal:
    let final = genFinal final // {
      overrideScope = g: attachScope (composeExtensions f g) genFinal;
      overrideScopeGenFinal = g: attachScope f (g genFinal);
      scopeGenFinal = genFinal;
      scopeOverrides = f;
    }; in final;
  attachEmptyScope = attachScope (final: prev: { });
in {
  pythonInterpreters = let
    pyInterpsPrev = pkgsPrev.pythonInterpreters;
  in if isScope pyInterpsPrev then pyInterpsPrev else attachEmptyScope (final:
    pyInterpsPrev.override (mapAttr "pkgs" (pkgs':
      mapAttr "callPackage" (callPackage:
        fn: flow (mapAttrOrElse "overrides" (overrides:
          pkgs'.lib.composeExtensions final.scopeOverrides overrides
        ) (pyFinal: pyPrev: pyPrev)) (callPackage fn)
      ) pkgs'
    ))
  );
}
```
