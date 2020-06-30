From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Tue, 30 Jun 2020 21:32:52 +0000
Message-ID: <43795.c652057493@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-652057493
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Not an answer to the previous question.)

I recently managed to build a local haskell program statically with the plain `nixpkgs`’s `pkgMusl` and setting
```
    pkgs.pkgsMusl.haskellPackages.foo.overrideAttrs (
      old: {
        configureFlags = [
          "--ghc-option=-optl=-static"
          "--extra-lib-dirs=${pkgs.pkgsMusl.gmp6.override { withStatic = true; }}/lib"
          "--extra-lib-dirs=${pkgs.pkgsMusl.zlib.static}/lib"
          "--extra-lib-dirs=${pkgs.pkgsMusl.libffi.overrideAttrs (old: { dontDisableStatic = true; })}/lib"
        ];
      }
    )
```
no need to pull in https://github.com/nh2/static-haskell-nix anymore! Thanks for upstreaming whatever led to this state. :-)
