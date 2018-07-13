From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Stack fails to build: Clang argument list too long
Date: Fri, 13 Jul 2018 01:37:15 +0000
Message-ID: <43435.c404699605@nixpkgs.nixlore.dev>
In-Reply-To: <43435@nixpkgs.nixlore.dev>
References: <43435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43435#issuecomment-404699605
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just hit this, too.  Here's a deterministic repro:
```nix
let
  fetchNixpkgs =
    { rev                             # The Git revision of nixpkgs to fetch
    , sha256                          # The SHA256 of the downloaded data
    , outputSha256 ? null             # The SHA256 fixed-output hash
    , system ? builtins.currentSystem # This is overridable if necessary
    }:

    if (0 <= builtins.compareVersions builtins.nixVersion "1.12")

    then (
      builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
        sha256 = outputSha256;
      })

    else (
      (rec {
        tarball = import <nix/fetchurl.nix> {
          url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
          inherit sha256;
        };

        builtin-paths = import <nix/config.nix>;
          
        script = builtins.toFile "nixpkgs-unpacker" ''
          "$coreutils/mkdir" "$out"
          cd "$out"
          "$gzip" --decompress < "$tarball" | "$tar" -x --strip-components=1
        '';

        nixpkgs = builtins.derivation ({
          name = "nixpkgs-${builtins.substring 0 6 rev}";

          builder = builtins.storePath builtin-paths.shell;

          args = [ script ];

          inherit tarball system;

          tar       = builtins.storePath builtin-paths.tar;
          gzip      = builtins.storePath builtin-paths.gzip;
          coreutils = builtins.storePath builtin-paths.coreutils;
        } // (if null == outputSha256 then { } else {
          outputHashMode = "recursive";
          outputHashAlgo = "sha256";
          outputHash = outputSha256;
        }));
      }).nixpkgs);

  nixpkgs = fetchNixpkgs {
     rev          = "d01a0a53ad42554d4519d501c48ba738cc88b501";
     sha256       = "1iyfqxvbrhy7nbgg6j2hq167m9p01nbqvlqgkbcc40zi67v1rsf0";
     outputSha256 = "10aafx13zpbywhpsykzavyrrpwwqpj9yr0ajnj6gvzmmvsip7fdm";
  };

  overlay = pkgsNew: pkgsOld: {
    haskellPackages = pkgsOld.haskellPackages.override {
      overrides = pkgsNew.haskell.lib.packageSourceOverrides {
        overrides = haskellPackagesNew: haskellPackagesOld: {
          stack =
            pkgsNew.haskell.lib.overrideSrc
              haskellPackagesOld.stack
              { src = pkgsNew.fetchFromGitHub {
                  owner = "commercialhaskell";

                  repo = "stack";

                  rev = "bcbfb1e90d1470ed6b9748b79e1655c52fc65b88";

                  sha256 = "bcbfb1e90d1470ed6b9748b79e1655c52fc65b88";
                };
              };
        };
      };
    };
  };

  pkgs = import nixpkgs { config = {}; overlays = [ overlay ]; system = "x86_64-darwin"; };

in
  pkgs.stack
```
