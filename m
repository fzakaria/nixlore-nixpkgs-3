From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] capitaine-cursors: 2.1 -> 3
Date: Sun, 10 Mar 2019 00:49:12 +0000
Message-ID: <57197.patch.35e62082fff3@nixpkgs.nixlore.dev>
In-Reply-To: <57197@nixpkgs.nixlore.dev>
References: <57197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57197/commits/35e62082fff306f36144f7cd487074177892ef09
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds white variant!
---
 pkgs/data/icons/capitaine-cursors/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/icons/capitaine-cursors/default.nix b/pkgs/data/icons/capitaine-cursors/default.nix
index 94a5449332b9..1044355d0f2e 100644
--- a/pkgs/data/icons/capitaine-cursors/default.nix
+++ b/pkgs/data/icons/capitaine-cursors/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   name = "capitaine-cursors-${version}";
-  version = "2.1";
+  version = "3";
 
   src = fetchFromGitHub {
     owner = "keeferrourke";
     repo = "capitaine-cursors";
     rev = "r${version}";
-    sha256 = "0ljvq1dqscp5gyf23qszn2ax80bxkqw2vx5zh3qln9vnzfascirb";
+    sha256 = "0pnfbmrn9nv8pryv6cbjcq5hl9366hzvz1kd8vsdkgb2nlfv5gdv";
   };
 
   postPatch = ''
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
   installPhase = ''
     install -dm 0755 $out/share/icons
     cp -pr dist $out/share/icons/capitaine-cursors
+    cp -pr dist-white $out/share/icons/capitaine-cursors-white
   '';
 
   meta = with stdenv.lib; {
