From: "Ben Justus Bals" <benbals@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] squeak: make production instead of debug build
Date: Mon, 04 May 2020 08:36:23 +0000
Message-ID: <86741.patch.15ea4f0e919e@nixpkgs.nixlore.dev>
In-Reply-To: <86741@nixpkgs.nixlore.dev>
References: <86741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86741/commits/15ea4f0e919ed2ae135fc7ea7777117199be3aa9
X-GitHub-Login: BenBals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/squeak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 9687d84d64ed..1bfe09eb8910 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     owner="OpenSmalltalk";
     repo="opensmalltalk-vm";
     rev="${version}";
-    sha256 = "0bpwbnpy2sb4gylchfx50sha70z36bwgdxraym4vrr93l8pd3dix";
+    sha256 = "0qxnmw5q836m09y7pkii1dwkjsjwa86pyhwxj11hxsf815r15c0v";
   };
 
   buildInputs = [
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildPhase = ''
    find . -type f -exec sed -i -e 's/\/usr\/bin\/env/${lib.escape ["/"] coreutils.outPath}\/bin\/env/g' {} \;
    ./scripts/updateSCCSVersions
-   cd build.linux64x64/squeak.cog.spur/build.debug
+   cd build.linux64x64/squeak.cog.spur/build
    printf "\n" | ./mvm
    make
   '';
