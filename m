From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Multi-package development environments
Date: Sat, 23 Jul 2016 19:26:55 +0000
Message-ID: <10902.c234735627@nixpkgs.nixlore.dev>
In-Reply-To: <10902@nixpkgs.nixlore.dev>
References: <10902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10902#issuecomment-234735627
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do this like so:

``` nix
let
  hp = haskellPackages.override {
   overrides = self: super: {
      pkg1 = self.callPackage ./pkg1 {};
      pkg2 = self.callPackage ./pkg2 {};
    };
  };
in hp.pkg1
```

Close @peti
