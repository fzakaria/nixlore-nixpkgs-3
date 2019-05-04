From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trouble compiling R/Rcpp library with all debug info
Date: Sat, 04 May 2019 20:22:29 +0000
Message-ID: <60941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60941
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following snippet for reproducing a crash in the `reticulate` R library, which you can run directly with nix-shell:
```nix
let pkgs = import <nixpkgs> {}; in
with { inherit (pkgs) mkShell enableDebugging rstudioWrapper rWrapper rPackages python3 gdb callPackage lib stdenv writeShellScriptBin; };

let
  keepDebugInfo' = stdenv: stdenv //
    { mkDerivation = args: stdenv.mkDerivation (args // {
        dontStrip = true;
        hardeningDisable = [ "all" ];
        preConfigure = ''
          export NIX_DEBUG=1
          export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -gdwarf -Og -O0 -g3 -g"
          '';
      });
    };
  stdenv = keepDebugInfo' pkgs.stdenv;
  my_rPackages = callPackage (pkgs.path + "/pkgs/development/r-modules") {
    overrides = {};
    pkgs = pkgs // { callPackage = lib.callPackageWith ( pkgs // { inherit stdenv; }); }; 
    };

  myR = selector: rWrapper.override { packages = selector my_rPackages; };
  rStuff = myR (p: with p; [ reticulate ]); #keras tensorflow ]);
  pyStuff = python.withPackages (p: with p; [ Keras tensorflow ]);

  debugsh = writeShellScriptBin "debug.sh" ''
    #! /usr/bin/env bash
    exec gdb -quiet\
        -ex "set auto-load safe-path /"\
        -ex "set confirm off"\
        -ex "run"\
        -ex "break py_run_string_impl"\
        -ex "run"\
        -ex "info shared"\
        -ex "info locals"\
        -ex "quit" \
        -ex "set confirm on" "$@"
    '';
in
  mkShell {
    name = "woo-science";
    buildInputs = [
      rStuff
      pyStuff
      gdb
      ];
    shellHook = ''
      exec R --slave --no-restore --vanilla --file=test.r -d ${debugsh}/bin/debug.sh'';
    }

```
The info locals gdb command always complains about no symbol table information, even though everything I looked at suggest that the .so file does have debug symbols in it, I tried to add all debug flags, ...

Does anyone know how to get this to work?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60941
