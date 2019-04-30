From: "edef" <edef@edef.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solvespace: 2.3-20180906 -> 2.3-20190422
Date: Tue, 30 Apr 2019 20:18:51 +0000
Message-ID: <60528.patch.b077fe4ffdce@nixpkgs.nixlore.dev>
In-Reply-To: <60528@nixpkgs.nixlore.dev>
References: <60528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60528/commits/b077fe4ffdce7eb87f5a7cd5d8c83d0b1ded3c2a
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/solvespace/default.nix           | 21 ++++---------------
 1 file changed, 4 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/graphics/solvespace/default.nix b/pkgs/applications/graphics/solvespace/default.nix
index 2e413839f00b..c1963e893d70 100644
--- a/pkgs/applications/graphics/solvespace/default.nix
+++ b/pkgs/applications/graphics/solvespace/default.nix
@@ -3,12 +3,13 @@
 , wrapGAppsHook
 }:
 stdenv.mkDerivation rec {
-  name = "solvespace-2.3-20180906";
-  rev = "258545a334098cf25c1c9f4cd59b778dfe0b0d29";
+  name = "solvespace-2.3-20190422";
+  rev = "fa6622903010eb82b07b16adf06d31d5ffcd6bb9";
+
   src = fetchgit {
     url = https://github.com/solvespace/solvespace;
     inherit rev;
-    sha256 = "1wimh6l0zpk0vywcsd2minijjf6g550z8i3l8lpmfnl5przymc2v";
+    sha256 = "144w5l8cc5cpzqm6hjdp98a5k08whska1hmvwnz0c7glfji4z4dk";
     fetchSubmodules = true;
   };
 
@@ -22,20 +23,6 @@ stdenv.mkDerivation rec {
   ];
   enableParallelBuilding = true;
 
-  preConfigure = ''
-    patch CMakeLists.txt <<EOF
-    @@ -20,9 +20,9 @@
-     # NOTE TO PACKAGERS: The embedded git commit hash is critical for rapid bug triage when the builds
-     # can come from a variety of sources. If you are mirroring the sources or otherwise build when
-     # the .git directory is not present, please comment the following line:
-    -include(GetGitCommitHash)
-    +# include(GetGitCommitHash)
-     # and instead uncomment the following, adding the complete git hash of the checkout you are using:
-    -# set(GIT_COMMIT_HASH 0000000000000000000000000000000000000000)
-    +set(GIT_COMMIT_HASH $rev)
-    EOF
-  '';
-
   postInstall = ''
     substituteInPlace $out/share/applications/solvespace.desktop \
       --replace /usr/bin/ $out/bin/
