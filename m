From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages lose theire "overrideScope" attribute after a normal "override"
Date: Sun, 16 Aug 2015 16:31:41 +0000
Message-ID: <7953.c131579118@nixpkgs.nixlore.dev>
In-Reply-To: <7953@nixpkgs.nixlore.dev>
References: <7953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7953#issuecomment-131579118
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley, the following code will do that:
```
let

  inherit (import <nixpkgs> {}) pkgs;

  haskellPackages = pkgs.haskellPackages.override {
    overrides = self: super: {
      mkDerivation = drv: super.mkDerivation (drv // {
        enableLibraryProfiling = true;
      });
    };
  };

in

  haskellPackages.callPackage ./. {}
```
