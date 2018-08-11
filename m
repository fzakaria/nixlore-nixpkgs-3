From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cabal2nix` build fails on clean install
Date: Sat, 11 Aug 2018 23:33:22 +0000
Message-ID: <44915.c412308204@nixpkgs.nixlore.dev>
In-Reply-To: <44915@nixpkgs.nixlore.dev>
References: <44915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44915#issuecomment-412308204
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried this:
```
diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9cbec21640b..5c2b8c5b9c6 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1080,12 +1080,12 @@ self: super: {
   haddock-library_1_6_0 = doJailbreak (dontCheck super.haddock-library_1_6_0);
 
   # The test suite does not know how to find the 'cabal2nix' binary.
-  cabal2nix = overrideCabal super.cabal2nix (drv: {
+  cabal2nix = doJailbreak (overrideCabal super.cabal2nix (drv: {
     preCheck = ''
       export PATH="$PWD/dist/build/cabal2nix:$PATH"
       export HOME="$TMPDIR/home"
     '';
-  });
+  }));
 
   # Break out of "aeson <1.3, temporary <1.3".
   stack = doJailbreak super.stack;
```
... but it fails with errors related to the HPack API:
```
these derivations will be built:
  /nix/store/0k9svc4d8h359pcc7hygalhsfk6b1lwc-cabal2nix-2.10.2.drv
<snip>
Run jailbreak-cabal to lift version restrictions on build inputs.
<snip>
Dependency hpack -any: using hpack-0.28.2
<snip>
[15 of 17] Compiling Distribution.Nixpkgs.Haskell.PackageSourceSpec ( src/Distribution/Nixpkgs/Haskell/PackageSourceSpec.hs, dist/build/Distribution/Nixpkgs/Haskell/PackageSourceSpec.o )

src/Distribution/Nixpkgs/Haskell/PackageSourceSpec.hs:207:7: error:
    Not in scope: ‘Hpack.decodeOptionsProgramName’
    Neither ‘Hpack.Config’ nor ‘Hpack.Render’ exports ‘decodeOptionsProgramName’.
    |
207 |       Hpack.decodeOptionsProgramName = Hpack.ProgramName "cabal2nix"
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Distribution/Nixpkgs/Haskell/PackageSourceSpec.hs:207:40: error:
    Not in scope: data constructor ‘Hpack.ProgramName’
    Neither ‘Hpack.Config’ nor ‘Hpack.Render’ exports ‘ProgramName’.
    |
207 |       Hpack.decodeOptionsProgramName = Hpack.ProgramName "cabal2nix"
    |                                        ^^^^^^^^^^^^^^^^^
builder for '/nix/store/0k9svc4d8h359pcc7hygalhsfk6b1lwc-cabal2nix-2.10.2.drv' failed with exit code 1
```
