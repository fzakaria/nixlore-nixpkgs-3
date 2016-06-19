From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Compilation error for R on macosx
Date: Sun, 19 Jun 2016 02:52:19 +0000
Message-ID: <16240.c226976351@nixpkgs.nixlore.dev>
In-Reply-To: <16240@nixpkgs.nixlore.dev>
References: <16240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16240#issuecomment-226976351
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch fixes the problem on OS X:

``` diff
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 955dd9e..10865ae 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -376,6 +376,19 @@ let
     affyio = [ pkgs.zlib ];
     VariantAnnotation = [ pkgs.zlib ];
     snpStats = [ pkgs.zlib ];
+    KernSmooth = [ pkgs.gfortran pkgs.libintlOrEmpty ];
+    MASS = [ pkgs.libintlOrEmpty ];
+    class = [ pkgs.libintlOrEmpty ];
+    cluster = [ pkgs.gfortran pkgs.libintlOrEmpty ];
+    foreign = [ pkgs.libintlOrEmpty ];
+    lattice = [ pkgs.libintlOrEmpty ];
+    nnet = [ pkgs.libintlOrEmpty ];
+    Matrix = [ pkgs.libintlOrEmpty pkgs.gfortran ];
+    nlme = [ pkgs.libintlOrEmpty pkgs.gfortran ];
+    mgcv = [ pkgs.libintlOrEmpty pkgs.gfortran ];
+    rpart = [ pkgs.libintlOrEmpty ];
+    spatial = [ pkgs.libintlOrEmpty ];
+    survival = [ pkgs.libintlOrEmpty ];
   };

   packagesWithBuildInputs = {
```

... so you can use that to unblock yourself for now.

The same `R` package succeeds on Linux without the patch, so I'm investigating why Linux and OS X behave differently here.

The difference in `gfortran` requirements between OS X and Linux might be due to the fact that `gfortran` is built differently on OS X.  Here's the relevant excerpt for `pkgs/top-level/all-packages.nix`:

``` nix
  gfortran = if !stdenv.isDarwin then gfortran5
             else callPackage ../development/compilers/gcc/gfortran-darwin.nix {
    inherit (darwin) Libsystem;
  };
```

Similarly, `libintlOrEmpty` behaves differently between the two operating systems:

``` nix
  # On non-GNU systems we need GNU Gettext for libintl.
  libintlOrEmpty = stdenv.lib.optional (!stdenv.isLinux) gettext;
```

My intuition is that the right thing to do for the `libintlOrEmpty` is to just unconditionally add it as a `nativeBuildInput` for all R packages that require it since it already gives the correct operating-system-specific behavior.  I'm not sure whether or not it is a good idea to unconditionally add the `gfortran` dependency to all R packages that need it, given that Linux works without it.
