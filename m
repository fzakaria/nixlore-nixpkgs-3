From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: fix static cross compilation
Date: Fri, 18 Dec 2026 23:41:49 +0000
Message-ID: <604408.c7856517830@nixpkgs.nixlore.dev>
In-Reply-To: <604408@nixpkgs.nixlore.dev>
References: <604408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604408#issuecomment-7856517830
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218234149.J-jzKsr1BXYCYIGRnVKpeQrLZlTWvNVKlTsBYKbRxAs@z>

~~Edit: This breaks checkPhase on `pkgsStatic.aws-lc` on aarch64-multiplatform somehow. ????~~ User error, sorry.


I was originally writing this as a PR, but it ended up being a lot closer to what you have here than it was at first, so I'll just leave the description here as a comment instead:

Having linkmode=external is necessary for the static checkPhase, but breaks static+cross buildPhase. Instead of defining it for the entire derivation, move it inside preCheck instead, which allows them to both build fine.

Doing it this way also makes it more clear that the importance of this flag is scoped only to the tests, which I think is useful for understanding in the future. This is also why I've chosen to also add the extra gating, instead of just leaving it as static: documentation as code as to when this is actually needed, to help any potential investigators in the future. It would also be nice to write an explanatory comment to go with it, but that would require a deeper understanding of what's happening here than I have.

With this patch, all of these build: `nix build .#aws-lc .#pkgsStatic.aws-lc .#pkgsCross.aarch64-multiplatform.aws-lc .#pkgsCross.aarch64-multiplatform.pkgsStatic.aws-lc`

```diff
diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 009fa15589..4f018f2df9 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -72,8 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];

-  env.GOFLAGS = lib.optionalString stdenv.hostPlatform.isStatic "-ldflags=-linkmode=external";
-
   depsBuildBuild = [ go ];
   nativeBuildInputs = [
     writableTmpDirAsHomeHook
@@ -119,7 +117,13 @@ stdenv.mkDerivation (finalAttrs: {

   doCheck = enableTests;
   checkTarget = "run_tests";
-  preCheck = "export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES";
+  preCheck = ''
+    export AWS_LC_NUM_TEST_WORKERS=$NIX_BUILD_CORES
+  ''
+  # Nobody knows why. Enabling unconditionally doesn't break things but apepars to be unnecessary.
+  + lib.optionalString (stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    export GOFLAGS="-ldflags=-linkmode=external"
+  '';

   postInstall = ''
     moveToOutput lib/crypto/cmake "$dev"
```

Feel free to use it or ignore it.
