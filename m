From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Fri, 11 May 2018 15:34:13 +0000
Message-ID: <39981.c388399730@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-388399730
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can somebody (@7c6f434c, @FRidh?) help me figure out how to avoid all the `inherit xyz` in `default.nix`? I think I need some of `newScope`, `makeScope`, `import pkgs.path { overlays = [ (self: super: {...})] }` and `python.pkgs.override`. But whatever I try, it either eats all my RAM in endless recursion, doesn't recognize the overrides or doesn't allow me to define new packages.

Could someone give me a minimal example how to create a new scope that overrides one python package and one regular pacakge? Something like:

```
pkgs = nixpkgs.giveMeNewScope (self: super: {
    glpk = super.glpk.overrideDerivation (...); # regular package
    numpy = super.python2.pkgs.numpy.override {}; # python package
    fantasy-py = self.python2.callPackage ./fantasy-py.nix {}; # new python package
});
```
