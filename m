From: "Renzo Carbonara" <gnuk0001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghcjs packages: reflex, reflex-dom, dependent-sum_0_2_0_1, dependent-map_0_1_1_3, dependent-sum-template
Date: Thu, 24 Sep 2015 19:26:09 +0000
Message-ID: <10044.patch.6a1b3db22f8a@nixpkgs.nixlore.dev>
In-Reply-To: <10044@nixpkgs.nixlore.dev>
References: <10044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10044/commits/6a1b3db22f8a79ac94eea152b6c92db936876550
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-ghcjs.nix   | 73 +++++++++++++++++--
 1 file changed, 68 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs.nix b/pkgs/development/haskell-modules/configuration-ghcjs.nix
index 3a689105c1c1..76aeda511b36 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs.nix
@@ -84,12 +84,75 @@ self: super: {
     patches = [ ./patches/ghc-paths-nix-ghcjs.patch ];
   });
 
+  # reflex 0.3, made compatible with the newest GHCJS.
+  reflex = overrideCabal super.reflex (drv: {
+    src = pkgs.fetchFromGitHub {
+      owner = "k0001";
+      repo = "reflex";
+      rev = "e9b2f777ad07875149614e8337507afd5b1a2466";
+      sha256 = "005hr3s6y369pxfdlixi4wabgav0bb653j98788kq9q9ssgijlwn";
+    };
+    libraryHaskellDepends = [
+      self.base self.containers self.dependent-map_0_1_1_3
+      self.dependent-sum_0_2_0_1 self.exception-transformers self.mtl
+      self.primitive self.ref-tf self.semigroups self.template-haskell
+      self.these self.transformers self.transformers-compat
+    ];
+  });
+
+  # reflex-dom 0.2, made compatible with the newest GHCJS.
   reflex-dom = overrideCabal super.reflex-dom (drv: {
-    buildDepends = [
-      self.aeson self.base self.bytestring self.containers self.data-default
-      self.dependent-map self.dependent-sum self.ghcjs-dom self.lens self.mtl
-      self.ref-tf self.reflex self.safe self.semigroups self.text self.these
-      self.time self.transformers
+    src = pkgs.fetchFromGitHub {
+      owner = "k0001";
+      repo = "reflex-dom";
+      rev = "a117eae8e101198977611f87605a5cb2ae752fc7";
+      sha256 = "18m8ng2fgsfbqdvx5jxy23ndyyhafnxflq8apg5psdz3aqkfimzh";
+    };
+    libraryHaskellDepends = [
+      self.aeson self.base self.bifunctors self.bytestring self.containers
+      self.data-default self.dependent-map_0_1_1_3 self.dependent-sum_0_2_0_1
+      self.dependent-sum-template self.directory
+      self.exception-transformers self.ghcjs-dom self.lens self.mtl self.ref-tf
+      self.reflex self.safe self.semigroups self.text self.these self.time
+      self.transformers
     ];
   });
+
+  # required by reflex, reflex-dom
+  dependent-map_0_1_1_3 = self.callPackage (
+    { mkDerivation, base, containers, dependent-sum_0_2_0_1, stdenv
+    }:
+    mkDerivation {
+      pname = "dependent-map";
+      version = "0.1.1.3";
+      sha256 = "1by83rrv8dfn5lxrpx3qzs1lg31fhnzlqy979h8ampyxd0w93pa4";
+      libraryHaskellDepends = [ base containers dependent-sum_0_2_0_1 ];
+      homepage = "https://github.com/mokus0/dependent-map";
+      description = "Dependent finite maps (partial dependent products)";
+      license = "unknown";
+    }
+  ) {};
+
+  # required by reflex, reflex-dom
+  dependent-sum_0_2_0_1 = self.callPackage (
+    { mkDerivation, base, stdenv
+    }:
+    mkDerivation {
+      pname = "dependent-sum";
+      version = "0.2.1.0";
+      sha256 = "1h6wsrh206k6q3jcfdxvlsswbm47x30psp6x30l2z0j9jyf7jpl3";
+      libraryHaskellDepends = [ base ];
+      homepage = "https://github.com/mokus0/dependent-sum";
+      description = "Dependent sum type";
+      license = stdenv.lib.licenses.publicDomain;
+    }
+  ) {};
+
+  # required by reflex-dom
+  dependent-sum-template = overrideCabal super.dependent-sum-template (drv: {
+    libraryHaskellDepends = [
+      self.base self.dependent-sum_0_2_0_1 self.template-haskell self.th-extras
+    ];
+  });
+
 }
