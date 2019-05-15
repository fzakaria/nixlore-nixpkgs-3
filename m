From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupiter: add a kernel jsFile option
Date: Wed, 15 May 2019 23:56:43 +0000
Message-ID: <61177.c492865776@nixpkgs.nixlore.dev>
In-Reply-To: <61177@nixpkgs.nixlore.dev>
References: <61177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61177#issuecomment-492865776
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sveitser Here's the config I use:
```nix
  services.jupyter.enable = true;
  services.jupyter.password = "'sha1:1b961dc713fb:88483270a63e57d18d43cf337e629539de1436ba'";
  services.jupyter.kernels = {
    python3 = let
      env = (pkgs.python3.withPackages (pythonPackages: with pythonPackages; [
        ipykernel
        pandas
        scikitlearn
      ]));
    in {
      displayName = "Python 3 for machine learning";
      argv = [
        "${env.interpreter}"
        "-m"
        "ipykernel_launcher"
        "-f"
        "{connection_file}"
      ];
      language = "python";
      logo32 = env + "/${env.sitePackages}/ipykernel/resources/logo-32x32.png";
      logo64 = env + "/${env.sitePackages}/ipykernel/resources/logo-64x64.png";
    };

    haskell = let
      callPackage = lib.callPackageWith pkgs;
      ihaskell = ./ihaskell-with-pkgs-unstable {};
      ihaskellEnv = ihaskell.ihaskellEnv;
      ihaskellWrapperSh = ihaskell.ihaskellWrapperSh;

    in {
      displayName = "Haskell";
      argv = [
        "${ihaskellWrapperSh}/bin/ihaskell-wrapper"
        "kernel"
        "--ghclib"
        "${ihaskellEnv}/lib/ghc-${ihaskellEnv.version}"
        # "--debug"
        "+RTS"
        "-M3g"
        "-N2"
        "-RTS"
        "{connection_file}"

      ];
      jsFile = ihaskell.ihaskellJsFile;
      logo64 = ihaskell.ihaskellLogo64;
      language = "haskell";
    };
  };
```
with `./ihaskell-with-pkgs-unstable` defined as:
```nix
{ lib }:
  let
    ihaskellNixpkgsCfg = {
      # allowBroken = true;

      packageOverrides = super: let self = super.pkgs; in
        let
            # See pkgs/development/haskell-modules/lib.nix for available helpers.
            overrideCabal = super.haskell.lib.overrideCabal;
            unmarkBroken = drv: super.haskell.lib.overrideCabal drv (drv: { broken = false; });
            doJailbreak = super.haskell.lib.doJailbreak;
            overrideSrc = super.haskell.lib.overrideSrc;
            addSetupDepend = super.haskell.lib.addSetupDepend;
        in rec
      {
        haskell = super.haskell // {
          packageOverrides = self: super: rec {
            /*
            haskell-src-meta = super.haskell-src-meta.overrideScope (self: super: { haskell-src-exts = self.haskell-src-exts_1_21_0; });
            ihaskell-charts = doJailbreak (unmarkBroken super.ihaskell-charts);
            Chart = overrideCabal super.Chart (drv: {
              broken = false;
              jailbreak = true;
              # preConfigure = ''
              #   sed -i ihaskell-charts -E \
              #     -e 's#(lens[^<]+)< *4.17#\1<4.50#g'
              # '';
            });
            */
            static-canvas = doJailbreak (unmarkBroken super.static-canvas);

            Chart = self.callHackageDirect {
              pkg = "Chart";
              ver = "1.9.1";
              sha256 = "0aiq9r78yhma1xzhwl2xlzwqb2c59k6a4jjvdpninwm6lngac3s7";
            } {};
            Chart-cairo = self.callHackageDirect {
              pkg = "Chart-cairo";
              ver = "1.9.1";
              sha256 = "0ambbkxbndjqxr0c4pysn87b3z0f8zpgvldj4qjbyazadna9k807";
            } {};
          };
        };
      };
    };
    # ihaskellNixpkgs = pkgs;

    ihaskellNixpkgsSrc = builtins.fetchTarball {
      url = "https://github.com/NixOS/nixpkgs-channels/archive/2df17ecf1b748379a349f763f376bad173bff83b.tar.gz";
      sha256 = "10s6p0i3g4jkmdgfh3zb73baapks6gwcfl2p9hc3j490ly2wa0kv";
    };
    ihaskellNixpkgs = import "${ihaskellNixpkgsSrc}" { config = ihaskellNixpkgsCfg; };

    ihaskellCleanSource = name: type: let
      baseName = baseNameOf (toString name);
    in lib.cleanSourceFilter name type && !(
      (type == "directory" && (builtins.elem baseName [ ".stack-work" "dist"])) ||
      builtins.any (lib.flip lib.hasSuffix baseName) [ ".hi" ".ipynb" ".sock" ".yaml" ".yml" ]
    );
    ihaskellSourceFilter = src: name: type: let
      relPath = lib.removePrefix (toString src + "/") (toString name);
    in ihaskellCleanSource name type && !( builtins.any (lib.flip lib.hasPrefix relPath) [
      "notebooks" "demo" "docker" "image"
    ]);


    ihaskellRepoLocal = builtins.filterSource (ihaskellSourceFilter ../../IHaskell) ../../IHaskell;
    ihaskellRepoRemote = builtins.fetchTarball {
      url = "https://github.com/jraygauthier/IHaskell/archive/534c0ac45544d7a79c07027678a04eb4b40f2bc3.tar.gz";
      sha256 = "07x0y7w2iscs9607shrxsx9iyjgjg2pcq8fdzrx43iipn4376q9a";
    };

    # ihaskellRepo = ihaskellRepoLocal;
    ihaskellRepo = ihaskellRepoRemote;

    ihaskellSystemPackages = pkgs: [
    ];

    ihaskellPackages = hps: with hps; [
      ihaskell-blaze
      ihaskell-diagrams
      ihaskell-charts

      # [ihaskell-display: IHaskell display instances for basic types
      # ](http://hackage.haskell.org/package/ihaskell-display)
      # > Deprecated. in favor of ihaskell
      # ihaskell-display

      # Error: HList
      # ihaskell-aeson
      # Error: HList
      # ihaskell-rlangqq
      ihaskell-gnuplot
      ihaskell-graphviz
      ihaskell-hatex
      ihaskell-juicypixels
      ihaskell-magic
      # Error: No instance for (Control.Monad.Fail.MonadFail Axis)
      # ihaskell-plot
      ihaskell-static-canvas
      /*
      # Compiles but takes a lot of time to do so.
      # Also:
      # [ihaskell-widgets runs with no error, however, displays no widget ·
      # Issue #870 · gibiansky/IHaskell](https://github.com/gibiansky/IHaskell/issues/870)
      ihaskell-widgets
      */
    ];

    ihaskellRelease86 = (import "${ihaskellRepo}/release-8.6.nix" {
      nixpkgs = ihaskellNixpkgs;
      packages = ihaskellPackages;
      systemPackages = ihaskellSystemPackages;
    });
  in
ihaskellRelease86
```
