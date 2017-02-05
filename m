From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Export haskellSrc2nix, hackage2nix. Prefer local builds. Name arg optional.
Date: Sun, 05 Feb 2017 20:40:35 +0000
Message-ID: <22471.patch.13aed5491f6e@nixpkgs.nixlore.dev>
In-Reply-To: <22471@nixpkgs.nixlore.dev>
References: <22471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22471/commits/13aed5491f6e2820b3296a98e2e0186aacf67156
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/default.nix | 63 ++++++++++++--------
 1 file changed, 38 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/haskell-modules/default.nix b/pkgs/development/haskell-modules/default.nix
index b42f94a36352..71c1a403e0d2 100644
--- a/pkgs/development/haskell-modules/default.nix
+++ b/pkgs/development/haskell-modules/default.nix
@@ -55,37 +55,50 @@ let
         inherit packages;
       };
 
-      haskellSrc2nix = { name, src, sha256 ? null }:
-        let
-          sha256Arg = if isNull sha256 then "" else ''--sha256="${sha256}"'';
-        in pkgs.stdenv.mkDerivation {
-          name = "cabal2nix-${name}";
-          buildInputs = [ pkgs.cabal2nix ];
-          phases = ["installPhase"];
-          LANG = "en_US.UTF-8";
-          LOCALE_ARCHIVE = pkgs.lib.optionalString pkgs.stdenv.isLinux "${pkgs.glibcLocales}/lib/locale/locale-archive";
-          installPhase = ''
-            export HOME="$TMP"
-            mkdir -p "$out"
-            cabal2nix --compiler=${self.ghc.name} --system=${stdenv.system} ${sha256Arg} "${src}" > "$out/default.nix"
-          '';
-      };
-
-      hackage2nix = name: version: haskellSrc2nix {
-        name   = "${name}-${version}";
-        sha256 = ''$(sed -e 's/.*"SHA256":"//' -e 's/".*$//' "${all-cabal-hashes}/${name}/${version}/${name}.json")'';
-        src    = "${all-cabal-hashes}/${name}/${version}/${name}.cabal";
-      };
-
     in
       import ./hackage-packages.nix { inherit pkgs stdenv callPackage; } self // {
 
         inherit mkDerivation callPackage;
 
-        callHackage = name: version: self.callPackage (hackage2nix name version);
+        # Creates a Haskell package from a source package by calling cabal2nix
+        # on the source.
+        haskellSrc2nix = { src, name ? "src", sha256 ? null }:
+          pkgs.stdenv.mkDerivation {
+            name = "cabal2nix-${name}";
+            buildInputs = [ pkgs.cabal2nix ];
+            phases = ["installPhase"];
+            LANG = "en_US.UTF-8";
+            LOCALE_ARCHIVE = pkgs.lib.optionalString pkgs.stdenv.isLinux
+              "${pkgs.glibcLocales}/lib/locale/locale-archive";
+            installPhase = ''
+              export HOME="$TMP"
+              mkdir -p "$out"
+              cabal2nix --compiler=${self.ghc.name} --system=${stdenv.system} \
+                ${pkgs.lib.optionalString (!(isNull sha256))
+                    "--sha256=${sha256}"} \
+                "${src}" > "$out/default.nix"
+            '';
+            preferLocalBuild = true;
+        };
+
+        # Creates a Haskell package from a name and version, as seen in Hackage.
+        # Note that this only works for the name and version combinations
+        # present in `all-cabal-hashes`.
+        hackage2nix = name: version: self.haskellSrc2nix {
+          name   = "${name}-${version}";
+          sha256 = ''$(sed -e 's/.*"SHA256":"//' -e 's/".*$//' \
+                       "${all-cabal-hashes}/${name}/${version}/${name}.json")'';
+          src    = "${all-cabal-hashes}/${name}/${version}/${name}.cabal";
+        };
+
+        # Call a Haskell package created from its Hackage definition. See
+        # `hackage2nix'.
+        callHackage = name: version:
+          self.callPackage (self.hackage2nix name version);
 
-        # Creates a Haskell package from a source package by calling cabal2nix on the source.
-        callCabal2nix = name: src: self.callPackage (haskellSrc2nix { inherit src name; });
+        # Call a Haskell package created from its source. See `haskellSrc2nix'.
+        callCabal2nix = name: src:
+          self.callPackage (self.haskellSrc2nix { inherit src name; });
 
         ghcWithPackages = selectFrom: withPackages (selectFrom self);
 
