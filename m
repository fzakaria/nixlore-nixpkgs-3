From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genericCallCabal2nix: init
Date: Thu, 31 Jan 2019 01:40:26 +0000
Message-ID: <54970.patch.7e42dbaa5c01@nixpkgs.nixlore.dev>
In-Reply-To: <54970@nixpkgs.nixlore.dev>
References: <54970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54970/commits/7e42dbaa5c0187cce5dc09d57a45b453969245c3
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unify all the various `haskellSrc2nix` calls into a generic API that's
more convenient than `packageSourceOverrides`.
---
 .../haskell-modules/cabal2nix-generators.nix  | 179 ++++++++++++++++++
 pkgs/development/haskell-modules/lib.nix      |  32 ++++
 .../haskell-modules/make-package-set.nix      |  48 +----
 3 files changed, 216 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/cabal2nix-generators.nix

diff --git a/pkgs/development/haskell-modules/cabal2nix-generators.nix b/pkgs/development/haskell-modules/cabal2nix-generators.nix
new file mode 100644
index 000000000000..c172bbe14221
--- /dev/null
+++ b/pkgs/development/haskell-modules/cabal2nix-generators.nix
@@ -0,0 +1,179 @@
+{ pkgs, stdenv, all-cabal-hashes, callPackage, self, overrideCabal }:
+
+let
+  all-cabal-hashes-component = name: version: pkgs.runCommand "all-cabal-hashes-component-${name}-${version}" {} ''
+    tar --wildcards -xzvf ${all-cabal-hashes} \*/${name}/${version}/${name}.{json,cabal}
+    mkdir -p $out
+    mv */${name}/${version}/${name}.{json,cabal} $out
+  '';
+in {
+  # Runs cabal2nix on a cabal file for a Hackage package. This
+  # function will try to find the best way to get the cabal file for
+  # this package depending on the parameters given. If revision and
+  # revisionSha256 are specified, it will use that cabal file. If a
+  # sha256 is supplied, it will use the package's release tarball to
+  # find the cabal file. Otherwise, it will lookup the package in
+  # all-cabal-hashes and use the cabal file found there.
+  #
+  # As consequences, this means that supplying a sha256 but no
+  # revision will use the 0th revision, and supplying neither a
+  # revision nor a sha256 will use whatever revision happens to be in
+  # all-cabal-hashes.
+  #
+  # When sha256 is specified, all-cabal-hashes isn't needed to find
+  # the tarball's hash, so it is avoided for the cabal file as
+  # well. Although this does mean that the revision is potentially
+  # older, it also means that package versions that haven't been
+  # checked into nixpkgs's version of all-cabal-hashes yet are
+  # available.
+  #
+  # Note: Unfortunately, cabal2nix can't be instructed to emit a
+  # chosen revision number and hash, so specifying a reivion is only
+  # useful for helping cabal2nix spit out the correct list of
+  # dependencies, in case a revision helps with that. The revision
+  # does get properly set in genericCallCabal2nix, though.
+  genericHackage2nix =
+    { pname
+    , version ? null
+    , sha256 ? null
+    , revision ? null
+    , revisionSha256 ? null
+    , extraCabal2nixOptions ? ""
+    }:
+    let
+      pkgver = "${pname}-${version}";
+
+      component = all-cabal-hashes-component pname version;
+
+      realSha256 =
+        if sha256 != null
+        then sha256
+        else (builtins.fromJSON (builtins.readFile "${component}/${pname}.json")).package-hashes.SHA256;
+
+      revisionCabal =
+        assert (stdenv.lib.assertMsg (revisionSha256 != null) "Setting revision requires setting revisionSha256.");
+        pkgs.fetchurl {
+          url = "http://hackage.haskell.org/package/${pkgver}/revision/${revision}.cabal";
+          sha256 = revisionSha256;
+        };
+
+      # By using the same sha256 that will be passed to
+      # generic-builder, we guarantee that at least this is not an
+      # extraneous derivation.
+      tarball = pkgs.fetchurl {
+        url = "mirror://hackage/package/${pkgver}/${pkgver}.tar.gz";
+        inherit sha256;
+      };
+      tarballCabal =
+        if sha256 == null
+        # If the user is not supplying a hash, we are relying on
+        # all-cabal-hashes anyway. Might as well use it for the
+        # cabal file to potentially get a newer revision, and to
+        # avoid creating another extraneous derivation.
+        then component
+        # If we do need to fetch the cabal file, use the source
+        # tarball, as we can't infer a newer revision.
+        else pkgs.runCommand "${pkgver}-cabal" {} ''
+          mkdir -p $out
+          tar -xOzf ${tarball} ${pkgver}/${pname}.cabal > $out/${pname}.cabal
+        '';
+
+      cabalFile = if revision != null then revisionCabal else "${tarballCabal}/${pname}.cabal";
+    in self.haskellSrc2nix {
+      name = pname;
+      inherit extraCabal2nixOptions;
+      src = cabalFile;
+      sha256 = realSha256;
+    };
+
+  # Convenience wrapper around genericHackage2nix. Always gets
+  # information from all-cabal-hashes.
+  hackage2nix = pname: version:
+    self.genericHackage2nix { inherit pname version; };
+
+  # Runs cabal2nix on a package's cabal file, and uses
+  # import-from-derivation to call the resulting expression.
+  #
+  # If src is specified, the cabal file in that directory is used. If
+  # src is filterable with cleanSourceWith, it is filtered down to
+  # just the cabal file to ensure the entire src isn't copied into the
+  # Nix store on every eval.
+  #
+  # If no src is specified, the remaining parameters are delegated to
+  # genericHackage2nix to get the cabal file from Hackage.
+  #
+  # In both cases, the Nix expression is called with callPackage. The
+  # returned derivation is modified slightly with overrideCabal before
+  # being returned by genericCallCabal2nix.
+  #
+  # If src is specified, it is re-set in the overrideCabal, so that if
+  # the src was filtered for its cabal file, the full src is used for
+  # building the package.
+  #
+  # The derivation yielding the Nix expression is made a build-time
+  # dependency, so that garbage collecting with 'keep-outputs = true'
+  # will not collect the Nix expression. This derivation is also made
+  # available as the cabal2nixDeriver attr.
+  #
+  # Finally, if a revision is specified, then genericHackage2nix will
+  # use that to get the right cabal file from Hackage, but it won't be
+  # used during building. Therefore the revision and editedCabalFile
+  # arguments are modified accordingly by genericCallCabal2nix to use
+  # the right revision.
+  genericCallCabal2nix =
+    { pname
+    , version ? null
+    , src ? null
+    , sha256 ? null
+    , revision ? null
+    , revisionSha256 ? null
+    , extraCabal2nixOptions ? ""
+    }@settings:
+    args:
+    let
+      filter = path: type:
+        stdenv.lib.hasSuffix "${pname}.cabal" path ||
+        baseNameOf path == "package.yaml";
+      expr =
+        if src == null
+        then self.genericHackage2nix (builtins.removeAttrs settings ["src"])
+        else self.haskellSrc2nix {
+          name = pname;
+          inherit extraCabal2nixOptions;
+          src =
+            if stdenv.lib.canCleanSource src
+            then stdenv.lib.cleanSourceWith { inherit src filter; }
+            else src;
+        };
+    in overrideCabal (callPackage expr args) (old: {
+      preConfigure = ''
+        # Generated from ${expr}
+        ${old.preConfigure or ""}
+      '';
+      passthru = old.passthru or {} // { cabal2nixDeriver = expr; };
+    } // stdenv.lib.optionalAttrs (src != null) {
+      # In case we filtered down to metadata files. Also, make sure
+      # not to set `src = null` so that src can be pulled
+      # automatically from Hackage in generic-builder.
+      inherit src;
+    } // stdenv.lib.optionalAttrs (revision != null) {
+      inherit revision;
+      editedCabalFile = revisionSha256;
+    });
+
+  # This function does not depend on all-cabal-hashes and therefore will work
+  # for any version that has been released on hackage as opposed to only
+  # versions released before whatever version of all-cabal-hashes you happen
+  # to be currently using.
+  callHackageDirect = {pkg, ver, sha256}:
+    self.genericCallCabal2nix { pname = pkg; version = ver; inherit sha256; };
+
+  callHackage = pname: version:
+    self.genericCallCabal2nix { inherit pname version; };
+
+  # Creates a Haskell package from a source package by calling cabal2nix on the source.
+  callCabal2nixWithOptions = pname: src: extraCabal2nixOptions:
+    self.genericCallCabal2nix { inherit pname src extraCabal2nixOptions; };
+
+  callCabal2nix = pname: src: args: self.callCabal2nixWithOptions pname src "" args;
+}
diff --git a/pkgs/development/haskell-modules/lib.nix b/pkgs/development/haskell-modules/lib.nix
index 9f18db1e6e95..8b8df44c93de 100644
--- a/pkgs/development/haskell-modules/lib.nix
+++ b/pkgs/development/haskell-modules/lib.nix
@@ -52,6 +52,38 @@ rec {
                              else self.callHackage;
       in generateExprs name src {}) overrides;
 
+  # : Map Name Args -> HaskellPackageOverrideSet
+  #
+  # Args is the type of arguments accepted by genericCallCabal2nix,
+  # except that pname is defaulted to the attrname. The resulting
+  # package override set will use genericCallCabal2nix to set packages
+  # based on the Hackage or src details you provide.
+  #
+  # Example:
+  #
+  #     haskellPackages.extend(genericSourceOverrides {
+  #       # Gets foo from Hackage, using your sha256 for the tarball.
+  #       foo.version = "0.1.0.0";
+  #       foo.sha256 = "...";
+  #
+  #       # Gets bar from Hackage, using all-cabal-hashes for sha256 and the cabal file.
+  #       bar.version = "0.1.0.0";
+  #
+  #       # Gets foobar from Hackage, using all-cabal-hashes for the
+  #       # sha256, but the specified revision for the cabal file.
+  #       foobar.version = "0.1.0.0";
+  #       foobar.revision = "2";
+  #       foobar.revisionSha256 = "...";
+  #
+  #       # Builds baz from a custom source.
+  #       baz.src = fetchFromGitHub { ... };
+  #     })
+  genericSourceOverrides =
+    overrides: self: super:
+      lib.mapAttrs
+        (pname: settings: self.genericCallCabal2nix ({ inherit pname; } // settings) {})
+        overrides;
+
   /* doCoverage modifies a haskell package to enable the generation
      and installation of a coverage report.
 
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index b4cd7fee311b..39ca32a646bd 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -136,18 +136,6 @@ let
       '';
   };
 
-  all-cabal-hashes-component = name: version: pkgs.runCommand "all-cabal-hashes-component-${name}-${version}" {} ''
-    tar --wildcards -xzvf ${all-cabal-hashes} \*/${name}/${version}/${name}.{json,cabal}
-    mkdir -p $out
-    mv */${name}/${version}/${name}.{json,cabal} $out
-  '';
-
-  hackage2nix = name: version: let component = all-cabal-hashes-component name version; in self.haskellSrc2nix {
-    name   = "${name}-${version}";
-    sha256 = ''$(sed -e 's/.*"SHA256":"//' -e 's/".*$//' "${component}/${name}.json")'';
-    src    = "${component}/${name}.cabal";
-  };
-
   # Adds a nix file as an input to the haskell derivation it
   # produces. This is useful for callHackage / callCabal2nix to
   # prevent the generated default.nix from being garbage collected
@@ -168,42 +156,16 @@ let
       };
     });
 
+  cabal2nixGenerators = callPackage ./cabal2nix-generators.nix { inherit all-cabal-hashes self overrideCabal; };
+
 in package-set { inherit pkgs stdenv callPackage; } self // {
 
-    inherit mkDerivation callPackage haskellSrc2nix hackage2nix buildHaskellPackages;
+    inherit mkDerivation callPackage haskellSrc2nix buildHaskellPackages;
 
     inherit (haskellLib) packageSourceOverrides;
 
-    callHackage = name: version: callPackageKeepDeriver (self.hackage2nix name version);
-
-    # This function does not depend on all-cabal-hashes and therefore will work
-    # for any version that has been released on hackage as opposed to only
-    # versions released before whatever version of all-cabal-hashes you happen
-    # to be currently using.
-    callHackageDirect = {pkg, ver, sha256}@args:
-      let pkgver = "${pkg}-${ver}";
-      in self.callCabal2nix pkg (pkgs.fetchzip {
-           url = "http://hackage.haskell.org/package/${pkgver}/${pkgver}.tar.gz";
-           inherit sha256;
-         });
-
-    # Creates a Haskell package from a source package by calling cabal2nix on the source.
-    callCabal2nixWithOptions = name: src: extraCabal2nixOptions: args:
-      let
-        filter = path: type:
-                   pkgs.lib.hasSuffix "${name}.cabal" path ||
-                   baseNameOf path == "package.yaml";
-        expr = self.haskellSrc2nix {
-          inherit name extraCabal2nixOptions;
-          src = if pkgs.lib.canCleanSource src
-                  then pkgs.lib.cleanSourceWith { inherit src filter; }
-                else src;
-        };
-      in overrideCabal (callPackageKeepDeriver expr args) (orig: {
-           inherit src;
-         });
-
-    callCabal2nix = name: src: args: self.callCabal2nixWithOptions name src "" args;
+    inherit (cabal2nixGenerators) genericHackage2nix hackage2nix genericCallCabal2nix
+      callHackageDirect callHackage callCabal2nixWithOptions callCabal2nix;
 
     # : { root : Path
     #   , name : Defaulted String
