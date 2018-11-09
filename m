From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: builtins.toPath deprecated
Date: Fri, 09 Nov 2018 19:47:18 +0000
Message-ID: <50060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50060
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nix/commit/0bea4a50e035c06805ac65360b1b50d3681e4f87

Scope
```
$ git grep toPath
lib/strings.nix:    && dirOf (builtins.toPath x) == builtins.storeDir;
lib/strings.nix:      absolutePaths = builtins.map (path: builtins.toPath (root + "/" + path)) relativePaths;
lib/tests/misc.nix:        asPath = isStorePath (builtins.toPath goodPath);
lib/tests/misc.nix:      path = /. + "/foo"; # toPath returns a string
nixos/lib/eval-config.nix:                   in if e == "" then [] else [(import (builtins.toPath e))];
nixos/modules/services/x11/desktop-managers/enlightenment.nix:    security.wrappers = (import (builtins.toPath "${e.enlightenment}/e-wrappers.nix")).security.wrappers;
pkgs/build-support/fetchdocker/default.nix:  # Abuse `builtins.toPath` to collapse possible double slashes
pkgs/build-support/fetchdocker/default.nix:  repoTag0 = builtins.toString (builtins.toPath "/${stripScheme registry}/${repository}/${imageName}");
pkgs/development/mobile/androidenv/androidndk.nix:            -d $out/libexec/${name} < ${ ./. + builtins.toPath ("/make_standalone_toolchain.py_" + "${version}" + ".patch") }
pkgs/development/r-modules/cran-packages.nix:  MC2toPath = derive2 { name="MC2toPath"; version="0.0.16"; sha256="0jdn9wpxavn2wrml907v23mfxr62wwjdh7487ihjj59g434ry7wh"; depends=[RNetCDF]; };
pkgs/os-specific/darwin/apple-source-releases/libsecurity_generic/default.nix:  makeFile = ../. + builtins.toPath "/${name}/GNUmakefile";
pkgs/servers/bird/default.nix:        (./. + (builtins.toPath "/dont-create-sysconfdir-${builtins.substring 0 1 version}.patch"))
pkgs/servers/monitoring/telegraf/default.nix:  goDeps = ./. + builtins.toPath "/deps-${version}.nix";
pkgs/servers/nosql/influxdb/default.nix:  goDeps = ./. + builtins.toPath "/deps-${version}.nix";
pkgs/tools/typesetting/tex/texlive/combine.nix:    (map (p: if lib.isDerivation p then builtins.toPath p else "") pkgs);
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50060
