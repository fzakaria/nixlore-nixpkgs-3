From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell opencv doesn't build anymore
Date: Tue, 16 Oct 2018 12:59:05 +0000
Message-ID: <47595.c430227380@nixpkgs.nixlore.dev>
In-Reply-To: <47595@nixpkgs.nixlore.dev>
References: <47595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47595#issuecomment-430227380
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the following example works using your nix expression (`opencvhs.nix`). Thank you very much.
```nix
# shell.nix
let
  config = {
    packageOverrides = pkgs: rec {
      _opencv3 = (pkgs.opencv3.override {
        enableGtk3 = true;
      }).overrideDerivation (attrs: {
        doCheck = false;
      });
      haskellPackages = pkgs.haskellPackages.override {
        overrides = haskellPackagesNew: haskellPackagesOld: rec {
          opencv = pkgs.haskell.lib.dontCheck (
            haskellPackagesNew.callPackage ./opencvhs.nix {
              opencv = _opencv3;
            });
          };
        };
      };
    };
  rev = "18.09";
  url = "https://github.com/NixOS/nixpkgs/archive/${rev}.tar.gz";
  pkgs = import (fetchTarball url) { inherit config; };
in
(pkgs.haskellPackages.mkDerivation {
  pname = "myexec";
  version = "0.1";
  src = ./.;
  isLibrary = false;
  isExecutable = true;
  executableHaskellDepends = with pkgs.haskellPackages; [
    opencv
  ];
  license = pkgs.stdenv.lib.licenses.mit;
}).env
```
```haskell
-- image_display.hs
import Control.Monad ( void )
import qualified OpenCV as CV
import qualified Data.ByteString as B
import System.Environment (getArgs)
main :: IO ()
main = do
    args <- getArgs
    if null args
    then putStrLn "missing image filename"
    else do
        let filename = head args
        img <- CV.imdecode CV.ImreadUnchanged <$> B.readFile filename
        CV.withWindow "image display" $ \window -> do
            CV.imshow window img
            void $ CV.waitKey 0
```
