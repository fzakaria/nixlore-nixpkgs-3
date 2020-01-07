From: "Leonhard Markert" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lorri: set version correctly
Date: Tue, 07 Jan 2020 09:16:41 +0000
Message-ID: <77198.patch.63d7ff3a44f1@nixpkgs.nixlore.dev>
In-Reply-To: <77198@nixpkgs.nixlore.dev>
References: <77198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77198/commits/63d7ff3a44f143bc8747604bf98d892b7a45810e
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lorri/default.nix | 34 +++++++++++++++++++++++++------
 1 file changed, 28 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
index 8be6cf5a8a3b..483371e44861 100644
--- a/pkgs/tools/misc/lorri/default.nix
+++ b/pkgs/tools/misc/lorri/default.nix
@@ -12,29 +12,39 @@
 , Security
 }:
 
-rustPlatform.buildRustPackage rec {
+let
   pname = "lorri";
+  owner = "target";
+  homepage = "https://github.com/${owner}/${pname}";
+  repoUrl = "${homepage}.git";
+
+  # Run `eval $(nix-build -A lorri.updater)` after updating the revision!
+  rev = "03f10395943449b1fc5026d3386ab8c94c520ee3";
+in
+rustPlatform.buildRustPackage rec {
+  inherit pname;
   version = "unstable-2019-10-30";
 
   meta = with stdenv.lib; {
+    inherit homepage;
     description = "Your project's nix-env";
-    homepage = "https://github.com/target/lorri";
     license = licenses.asl20;
     maintainers = with maintainers; [ grahamc Profpatsch ];
   };
 
   src = fetchFromGitHub {
-    owner = "target";
+    inherit rev owner;
     repo = pname;
-    # Run `eval $(nix-build -A lorri.updater)` after updating the revision!
-    rev = "03f10395943449b1fc5026d3386ab8c94c520ee3";
     sha256 = "0fcl79ndaziwd8d74mk1lsijz34p2inn64b4b4am3wsyk184brzq";
   };
 
   cargoSha256 = "1daff4plh7hwclfp21hkx4fiflh9r80y2c7k2sd3zm4lmpy0jpfz";
   doCheck = false;
 
-  BUILD_REV_COUNT = src.revCount or 1;
+  # Run `eval $(nix-build -A lorri.updater)` after updating the revision to
+  # update BUILD_REV_COUNT.
+  BUILD_REV_COUNT = 310;
+
   RUN_TIME_CLOSURE = pkgs.callPackage ./runtime.nix {};
 
   nativeBuildInputs = with pkgs; [ nix direnv which ];
@@ -47,6 +57,18 @@ rustPlatform.buildRustPackage rec {
       set -euo pipefail
       cp ${src}/nix/runtime.nix ${toString ./runtime.nix}
       cp ${src}/nix/runtime-closure.nix.template ${toString ./runtime-closure.nix.template}
+
+      TMP=$(mktemp -d)
+      pushd $TMP > /dev/null
+      git clone ${repoUrl} > /dev/null 2> /dev/null
+      cd lorri
+      git checkout ${rev} > /dev/null 2> /dev/null
+      REV_COUNT="$(git log --pretty=%h | wc -l)"
+      popd > /dev/null
+      rm -rf $TMP
+
+      echo "BUILD_REV_COUNT = $REV_COUNT"
+      sed -i -e "s/^  BUILD_REV_COUNT = .\+;$/  BUILD_REV_COUNT = $REV_COUNT;/" ${toString ./default.nix}
     '';
     tests = {
       nixos = nixosTests.lorri;
