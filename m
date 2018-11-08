From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gin-config: init
Date: Thu, 08 Nov 2018 14:21:15 +0000
Message-ID: <49676.c437009570@nixpkgs.nixlore.dev>
In-Reply-To: <49676@nixpkgs.nixlore.dev>
References: <49676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49676#issuecomment-437009570
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49676&attempt_id=31bb95b4-d1a7-41a7-9620-3f8a3d58f038)

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.gin-config, python3Packages.gin-config

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `python3Packages.gin-config' because:
error: while evaluating the attribute 'propogatedBuildInputs' of the derivation 'python3.6-gin-config-0.1.1.2' at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/stdenv/generic/make-derivation.nix:180:11:
cannot coerce a list to a string, at /private/var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/grahamc-ndndx-vm/pkgs/development/python-modules/gin-config/default.nix:21:27

```
