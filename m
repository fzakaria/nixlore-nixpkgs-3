From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell packages that depend on JVM fail to build: "missing C library: jvm"
Date: Fri, 25 Nov 2016 06:55:23 +0000
Message-ID: <20669.c262891963@nixpkgs.nixlore.dev>
In-Reply-To: <20669@nixpkgs.nixlore.dev>
References: <20669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20669#issuecomment-262891963
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding my snippet to configuration-common.nix made it build and it was loadable in ghci, so that was meant as inspiration to a more permanent patch for nixpkgs. :)

This should work in your configuration.nix:

    pkgs :
    {
      packageOverrides = super: let self = super.pkgs; in
      {
        haskellPackageOverrides = with self.haskell.lib; super.haskellPackages.override {
          overrides = hself: hsuper: {
            jni3 = overrideCabal hself.jni (drv: {
              extraLibraries = (drv.extraLibraries or []) ++ [ self.openjdk ];
              configureFlags = (drv.configureFlags or []) ++ [
                "--extra-lib-dirs=${self.openjdk}/lib/openjdk/jre/lib/amd64/server"
              ];
            });
          };
        };
      };
    };
