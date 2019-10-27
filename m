From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sun, 27 Oct 2019 21:25:29 +0000
Message-ID: <67422.c546736091@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-546736091
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, for fun (wanting to experiment with mirroring Nixpkgs's structure in a NUR repo), you can actually do this on today's Nixpkgs with a bit of backing horror:

https://github.com/bb010g/nur-packages/commit/2ba91b8152bece48c6702559ffbc5bc58c440117

Uncommented, abridged, and slightly modified code taken from [`2ba91b8`:pkgs/default.nix#L47-87](https://github.com/bb010g/nur-packages/blob/2ba91b8152bece48c6702559ffbc5bc58c440117/pkgs/default.nix#L47-L87) using #67423 as an example:

```nix
let
  # pkgs = self;
  pkgs' = let
    inherit (pkgs) lib;
    pkgsScope = lib.makeScope pkgs.newScope (_: pkgs);
    pythonScopeOverrides = self: super: {
      pythonInterpreters = super.pythonInterpreters.override (o: {
        pkgs = o.pkgs // {
          callPackage = fn: args: o.pkgs.callPackage fn (let
            packageOverrides = pySelf: pySuper:
              pySuper.__extends__ or
                (let pyScope = lib.makeScope self.newScope (self: pySuper // {
                  inherit (self) callPackage;
                }); in if args ? packageOverrides then
                  pyScope.overrideScope' args.packageOverrides
                  else
                    pyScope);

              f = if lib.isFunction fn then fn else import fn;
              in if (lib.functionArgs f) ? packageOverrides then
                args // { inherit packageOverrides; }
              else
                args);
        };
      });
      inherit (self.pythonInterpreters) python37;
      python37Packages = self.python37.pkgs;
      python3 = self.python37;
      python3Packages = self.python3.pkgs;
    };
  in pkgsScope.overrideScope' pythonScopeOverrides;
in { inherit (pkgs'.python3Packages.overrideScope' (self: super: {
  jsonschema = self.jsonschema3;
  jupyterlab = self.callPackage ../applications/editors/jupyterlab { };
  jupyterlab_server = self.callPackage ../servers/jupyterlab { };
})) jupyterlab jupyterlab_server; }
```
