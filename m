From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Thu, 17 Aug 2017 00:17:59 +0000
Message-ID: <27657.c322934343@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-322934343
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have now found how I can backport this fix to `release-17.03` and use it in my Haskell build only (without cherry-picking the fix to avoid having to rebuild the world):

First define
```nix
customLdWrapper = pkgs.stdenv.mkDerivation {
  name = "custom-ld-wrapper";

  # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
  # The variable being set here exposes it as a bash variable
  # in `buildCommand`, where `substituteAll` will pick it up.
  coreutils_bin = pkgs.lib.getBin pkgs.coreutils;

  buildCommand = let ldWrapperPath = ./fast-ld-wrapper.sh; in ''
    mkdir -p $out/bin $out/nix-support

    wrap() {
      local dst="$1"
      local wrapper="$2"
      export prog="$3"
      substituteAll "$wrapper" "$out/bin/$dst"
      chmod +x "$out/bin/$dst"
    }

    wrap ld.gold ${ldWrapperPath} ${pkgs.lib.getBin pkgs.binutils}/bin/ld.gold
  '' +
  # We need all the files available that the real wrapper has, so we copy them over.
  ''
    cp -r ${pkgs.gcc}/nix-support $out
  '';
};
```
where [`fast-ld-wrapper.sh`](https://github.com/orivej/nixpkgs/blob/4964b104b946e889587407e27fa11f9412e24c8b/pkgs/build-support/cc-wrapper/ld-wrapper.sh) is the fixed version of the wrapper as provided in this PR.

But it turns out it is not enough to just put this package into `buildInputs` to have it on the PATH; my gcc will not use it, because `collect2` will set `COMPILER_PATH` to a path that contains the original `gcc-wrapper` and that takes precedence.

I had to pass it as `-optl-B/nix/store/...custom-ld-wrapper-.../bin` to ghc, and did that this way:
```nix
preConfigure = ''
  export FIXED_LD_WRAPPER_PATH=${pkgs.customLdWrapper}/bin
'';

# So that it also works in a cabal/Setup.hs build in nix-shell
shellHook = ''
  export FIXED_LD_WRAPPER_PATH=${pkgs.customLdWrapper}/bin
'';
```
and then define a custom `Setup.hs`:
```haskell
import Distribution.Simple
import Distribution.Simple.Setup
import Distribution.Simple.LocalBuildInfo (extraConfigArgs, configFlags)
import System.Environment (lookupEnv)
main = defaultMainWithHooks simpleUserHooks{
  confHook = \(genericPackageDescription, hookedBuildInfo) hookConfigFlags -> do
     -- TODO Remove this, the customLdWrapper nix derivation and
     --      all occurrences of FIXED_LD_WRAPPER_PATH once we are
     --      on nixpkgs 17.09.
     maybeLdPath <- lookupEnv "FIXED_LD_WRAPPER_PATH"
     let patchedConfigFlags = case maybeLdPath of
           Nothing -> hookConfigFlags
           Just path -> hookConfigFlags{ configProgramArgs = prependIfNotPresent ("ghc", ["-optl-B" ++ path]) (configProgramArgs hookConfigFlags) }
             where
               prependIfNotPresent :: (Eq a) => a -> [a] -> [a]
               prependIfNotPresent x xs = if x `elem` xs then xs else x:xs
     localBuildInfo <- (confHook simpleUserHooks) (genericPackageDescription, hookedBuildInfo) patchedConfigFlags
     putStrLn $
       "Setup.hs: Adding flag to tell GHC to use fixed nix gold ld-wrapper; configure arguments are: "
       ++ show (configProgramArgs $ configFlags localBuildInfo)
     return localBuildInfo
}
```
and set `build-type: Custom` in the `.cabal` file.

That sped up my `nix-build` by factor 2x.
