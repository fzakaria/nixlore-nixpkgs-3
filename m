From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc9103DebianBinary: init
Date: Mon, 28 Dec 2026 14:42:25 +0000
Message-ID: <607234.r6531954981@nixpkgs.nixlore.dev>
In-Reply-To: <607234@nixpkgs.nixlore.dev>
References: <607234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607234#pullrequestreview-6531954981
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228144225.MPMEGFtQANQVjmAsYZt6xPmIqteIJRmdbeSgBcskbIA@z>

Changes requested.

```patch
diff --git a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
index 2ce28d3a6638..69dcac14eb15 100644
--- a/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
+++ b/pkgs/development/compilers/ghc/9.10.3-debian-binary.nix
@@ -272,11 +272,11 @@ stdenv.mkDerivation (finalAttrs: {
       substituteInPlace $out/lib/ghc/lib/settings \
         --replace-fail ${debUsed.toolPrefix}gcc gcc \
         --replace-fail ${debUsed.toolPrefix}g++ g++ \
-        --replace-fail ${debUsed.toolPrefix}ld ld \
+        --replace-fail /usr/bin/${debUsed.toolPrefix}ld ld \
         --replace-fail ${debUsed.toolPrefix}ar ar \
         --replace-fail ${debUsed.toolPrefix}ranlib ranlib \
-        --replace-fail llc-18 llc \
-        --replace-fail opt-18 opt
+        --replace-fail llc-21 llc \
+        --replace-fail opt-21 opt
     ''; 
 
   # On Linux, use patchelf to modify the executables so that they can 
```

powerpc64-linux: With the above, building up to `haskell.compiler.ghc9103` works.
