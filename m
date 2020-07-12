From: "bolt12" <bolt12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Sun, 12 Jul 2020 21:57:27 +0000
Message-ID: <82245.c657281344@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-657281344
X-GitHub-Login: bolt12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today I experienced this error with nixos-20.03, which is weird given that by reading this thread I got the idea that this was already fixed.

Edit: I think this is because the package I was using does not have an executable, but the package only depends on base. How can I work around this?
Here's my derivation:

```nix
  shell = myHaskellPackages.shellFor {
    packages = p: [
      p."laop"
    ];
    buildInputs = with pkgs.haskellPackages; [
      myHaskellPackages.cabal-install
      pkgs.neo4j
      (import sources.niv {}).niv
      pkgs.nixpkgs-fmt
    ];
    withHoogle = true;
  };
```
