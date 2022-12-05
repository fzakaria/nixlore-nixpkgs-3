From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python's packageOverrides isn't composable
Date: Mon, 05 Dec 2022 21:50:51 +0000
Message-ID: <44426.c1338223044@nixpkgs.nixlore.dev>
In-Reply-To: <44426@nixpkgs.nixlore.dev>
References: <44426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44426#issuecomment-1338223044
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:+1: on the `overrideScope` solution. Here's how I'm using it.

I have two functions that each return sets of python packages.

1.  `modifiedPackagesOverlay` takes existing packages and changes properties; its `final` and `prev` are sets of `python3Packages`.
2.  `newPackagesOverlay` adds new packages; here `final` and `prev` correspond to top level packages, and python dependencies have to be specified via `python3Packages`.

The result is an overlay, exported as part of a flake. The `python3` that results from applying the overlay can be overridden in a similar manner.

```nix
{
  overlays.python = final: prev:
    let
      pythonPkgsScope = prev.python3.pkgs.overrideScope (prev.lib.composeManyExtensions [
        (_: _: newPackages final prev)
      ]);
    in
    {
      python3 = prev.python3 // {
        pkgs = pythonPkgsScope;

        packageOverrides = lib.warn ''
          `python3.packageOverrides` does not compose;
          instead, manually replace the `pkgs` attr of `python3` with `python3.pkgs.overrideScope` applied to the overrides.
        ''
          prev.python3.packageOverrides;
      };

      python3Packages = pythonPkgsScope;
    };
}
```

This overlay also works if applied _after_ one which uses `pythonOverrides`, but not if applied _before_.

\[Edit: turns out setting `python3Packages = final.python3.pkgs` now breaks MacOS evaluation… I'm not sure why, but this does work.\]
