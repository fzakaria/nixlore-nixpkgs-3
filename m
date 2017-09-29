From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Fri, 29 Sep 2017 12:41:42 +0000
Message-ID: <27319.c333115642@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-333115642
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks the evaluation of `callPackage ./foo {}` where `foo/default.nix` requires a `stdenv` argument. For example, I have  in my `~/.config/nixpkgs/config.nix`:

    haskellPackages = super.haskellPackages.override {
      overrides = self: super: {
        Cabal-git = self.callPackage /home/simons/src/cabal/Cabal {};
        cabal-install-git = (self.callPackage /home/simons/src/cabal/cabal-install {}).overrideScope (self: super: {
          Cabal = self.Cabal-git;
          hackage-security = pkgs.haskell.lib.dontCheck super.hackage-security;
        });
      };
    };

and `/home/simons/src/cabal` is a recent checkout of git://github.com/haskell/cabal.git. This used to work fine, but now I get the following error:

~~~
error: anonymous function at /home/simons/src/cabal/cabal-install/default.nix:1:1 called without required argument ‘stdenv’, at /home/simons/.nix-defexpr/lib/customisation.nix:218:76
~~~

git bisect says that e11dbc37103687fb0c57dce85209086b0d691a34 is the first commit to cause that failure.
