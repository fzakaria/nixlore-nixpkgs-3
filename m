From: =?utf-8?q?Manuel_B=C3=A4renz?= <programming@manuelbaerenz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP agda: Add cubical from package-index
Date: Fri, 15 May 2020 18:05:13 +0000
Message-ID: <87903.patch.d80cffc354bd@nixpkgs.nixlore.dev>
In-Reply-To: <87903@nixpkgs.nixlore.dev>
References: <87903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87903/commits/d80cffc354bd24ddafa94814609787ceba9a6826
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/agda/package-index.nix | 29 +++++++++++++++++++++++
 pkgs/top-level/agda-packages.nix          |  3 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/build-support/agda/package-index.nix

diff --git a/pkgs/build-support/agda/package-index.nix b/pkgs/build-support/agda/package-index.nix
new file mode 100644
index 000000000000..aeba88303cd3
--- /dev/null
+++ b/pkgs/build-support/agda/package-index.nix
@@ -0,0 +1,29 @@
+# Downloads the Agda Package Index from https://github.com/agda/package-index and parses it into nix derivations
+{ pkgs }:
+with pkgs.lib;
+with builtins;
+let
+  package-index = fetchTarball {
+    url = "https://github.com/agda/package-index/archive/1bae82e018550dd5fdf46d9d98277f396ee59c1d.tar.gz";
+    sha256 = "08fcbh2ci442zs29bdg83s898svbr8bw0jr32kkp280943cb57h7";
+  };
+  makeAgdaPackage = name: { mkDerivation }: mkDerivation rec {
+    inherit name;
+    pname = name;
+
+    src =
+      let
+        basePath = "${package-index}/src/${name}";
+        revDir = head (attrNames (readDir "${package-index}/src/${name}/versions/")); # For now grab some ref at random
+      in fetchGit {
+      url = readFile "${basePath}/url";
+      rev = readFile "${basePath}/versions/${revDir}/sha1";
+    };
+  };
+  makeAgdaPackageAttr = name: {
+    inherit name;
+    value = makeAgdaPackage name;
+  };
+  thing = listToAttrs (map makeAgdaPackageAttr (attrNames (readDir "${package-index}/src")));
+in
+thing
diff --git a/pkgs/top-level/agda-packages.nix b/pkgs/top-level/agda-packages.nix
index 3f4d7db0c7c7..b3cecb244a85 100644
--- a/pkgs/top-level/agda-packages.nix
+++ b/pkgs/top-level/agda-packages.nix
@@ -1,6 +1,7 @@
 { pkgs, lib, callPackage, newScope, Agda }:
 
 let
+  cubical = (import ../build-support/agda/package-index.nix { inherit pkgs; }).cubical;
   mkAgdaPackages = Agda: lib.makeScope newScope (mkAgdaPackages' Agda);
   mkAgdaPackages' = Agda: self: let
     callPackage = self.callPackage;
@@ -22,5 +23,7 @@ let
     agda-prelude = callPackage ../development/libraries/agda/agda-prelude { };
 
     agda-categories = callPackage ../development/libraries/agda/agda-categories { };
+
+    cubical = callPackage cubical {};
   };
 in mkAgdaPackages Agda
