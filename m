From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add versionedDerivation
Date: Mon, 11 Feb 2013 07:13:46 +0000
Message-ID: <310.patch.4afc546c283b@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310/commits/4afc546c283b72a22f2e15ab3796ed6483068aee
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/lib/misc.nix               | 11 ++++++++---
 pkgs/misc/misc.nix              |  4 ++++
 pkgs/top-level/all-packages.nix |  1 +
 3 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/lib/misc.nix b/pkgs/lib/misc.nix
index 8abebc6b6288..43e34b0950d7 100644
--- a/pkgs/lib/misc.nix
+++ b/pkgs/lib/misc.nix
@@ -321,12 +321,12 @@ rec {
   #
   # This function is best explained by an example:
   #
-  #     {version ? "2.0"} :
+  #     {version ? "2.x"} :
   #
   #     mkDerivation (mergeAttrsByVersion "package-name" version 
   #       { # version specific settings
   #         "git" = { src = ..; preConfigre = "autogen.sh"; buildInputs = [automake autoconf libtool];  };
-  #         "2.0" = { src = ..; };
+  #         "2.x" = { src = ..; };
   #       }
   #       {  // shared settings
   #          buildInputs = [ common build inputs ];
@@ -347,7 +347,12 @@ rec {
   # Very often it just happens that the "shared" code is the bigger part.
   # Then using this function might be appropriate.
   #
-  # Be aware that its easy to cause recompilations in all versions when using this function
+  # Be aware that its easy to cause recompilations in all versions when using
+  # this function - also if derivations get too complex splitting into multiple
+  # files is the way to go.
+  #
+  # See misc.nix -> versionedDerivation
+  # discussion: nixpkgs: pull/310
   mergeAttrsByVersion = name: version: attrsByVersion: base:
     mergeAttrsByFuncDefaultsClean [ { name = "${name}-${version}"; } base (maybeAttr version (throw "bad version ${version} for ${name}") attrsByVersion)];
 
diff --git a/pkgs/misc/misc.nix b/pkgs/misc/misc.nix
index df4a0ce81023..87be974ca969 100644
--- a/pkgs/misc/misc.nix
+++ b/pkgs/misc/misc.nix
@@ -6,6 +6,10 @@ in
 
 {
 
+  # description see mergeAttrsByVersion in lib/misc.nix
+  versionedDerivation = name: version: attrsByVersion: base:
+    pkgs.stdenv.mkDerivation (stdenv.lib.mergeAttrsByVersion name version attrsByVersion base);
+
   /*
     Usage example creating a derivation installing ruby, sup and a lib:
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8860d409c367..2eb0ee1d1280 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -176,6 +176,7 @@ let
   inherit lib config stdenvAdapters;
 
   inherit (lib) lowPrio hiPrio appendToName makeOverridable;
+  inherit (misc) versionedDerivation;
 
   # Applying this to an attribute set will cause nix-env to look
   # inside the set for derivations.
