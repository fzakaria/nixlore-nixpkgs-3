From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builtins.toPath is misbehaving
Date: Mon, 01 Jun 2015 14:21:55 +0000
Message-ID: <7624.c107514361@nixpkgs.nixlore.dev>
In-Reply-To: <7624@nixpkgs.nixlore.dev>
References: <7624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7624#issuecomment-107514361
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hadn't looked at this for a while, but it's worth noting that `toPath` is barely used in nixpkgs:

```
grep -r toPath nixpkgs
nixpkgs/nixos/lib/eval-config.nix:                   in if e == "" then [] else [(import (builtins.toPath e))];
nixpkgs/pkgs/development/r-modules/cran-packages.nix:MC2toPath = derive { name="MC2toPath"; version="0.0.16"; sha256="0jdn9wpxavn2wrml907v23mfxr62wwjdh7487ihjj59g434ry7wh"; depends=[RNetCDF]; };
nixpkgs/pkgs/os-specific/darwin/apple-source-releases/default.nix:    in callPackage (./. + builtins.toPath "/${namePath}");
nixpkgs/pkgs/top-level/all-packages.nix:      toPath = builtins.toPath;
nixpkgs/pkgs/top-level/all-packages.nix:        builtins ? pathExists && builtins.pathExists (toPath name);
nixpkgs/pkgs/top-level/all-packages.nix:        else if configFile != "" && pathExists configFile then import (toPath configFile)
nixpkgs/pkgs/top-level/all-packages.nix:        else if homeDir != "" && pathExists configFile2 then import (toPath configFile2)
nixpkgs/pkgs/applications/editors/vim/ft-nix-support.patch:+syn keyword     nixBuiltin         __currentSystem __currentTime __isFunction __getEnv __trace __toPath __pathExists
```

So simply changing `toPath` to a more sensible definition might be a reasonable course.
