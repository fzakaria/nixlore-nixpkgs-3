From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib.nix: initialize pkgs for the currentSystem
Date: Tue, 05 Nov 2019 09:16:30 +0000
Message-ID: <71791.c549733979@nixpkgs.nixlore.dev>
In-Reply-To: <71791@nixpkgs.nixlore.dev>
References: <71791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71791#issuecomment-549733979
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 
> Why does release-lib need pkgs at all?

`pkgs` is primarily used at call-sites of `release-lib`. 

In `nixpkgs` itself there are plenty of examples. For example `pkgs/top-level/release.nix` brings `pkgs` into scope [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L22) and uses `pkgs` in [lots](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L31) [of](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L38) [places](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L188).

At work I use the following for example:

```
      release-lib = import (pkgs.path + "/pkgs/top-level/release-lib.nix") { 
        # Here it would be great if I could specify:
        #   system = builtins.currentSystem;
        # Such that `release-lib.pkgs` is always evaluated for the current system 
        # which enables darwin users to evaluate this file 
        # without them needing a x86_64-linux builder.
      };

      jobs = release-lib.mapTestOn
        (lib.mapAttrsRecursiveCond
          (as: !lib.isDerivation as)
          (_path: drv: release-lib.supportedMatches (drv.meta.platforms or supportedSystems))
          release-lib.pkgs);
```
