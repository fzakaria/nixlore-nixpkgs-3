From: "Roman Volosatovs" <roman@thethingsnetwork.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skhd: 0.3.0 -> 0.3.3
Date: Sun, 12 May 2019 23:43:47 +0000
Message-ID: <61408.patch.748b7e34422f@nixpkgs.nixlore.dev>
In-Reply-To: <61408@nixpkgs.nixlore.dev>
References: <61408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61408/commits/748b7e34422f49d6b16c328d507596f3b8793690
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/skhd/default.nix | 10 +++++-----
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/darwin/skhd/default.nix b/pkgs/os-specific/darwin/skhd/default.nix
index 713847313c2c..7ec90c932361 100644
--- a/pkgs/os-specific/darwin/skhd/default.nix
+++ b/pkgs/os-specific/darwin/skhd/default.nix
@@ -1,17 +1,17 @@
-{ stdenv, fetchFromGitHub, Carbon }:
+{ stdenv, fetchFromGitHub, Carbon, CoreAudio }:
 
 stdenv.mkDerivation rec {
   name = "skhd-${version}";
-  version = "0.3.0";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = "skhd";
     rev = "v${version}";
-    sha256 = "13pqnassmzppy2ipv995rh8lzw9rraxvi0ph6zgy63cbsdfzbhgl";
+    sha256 = "0bmsr4g2sm1hps9rqpcfp3b9yfp3bidjyfbhx8f8a7mlpk59ib4c";
   };
 
-  buildInputs = [ Carbon ];
+  buildInputs = [ Carbon CoreAudio ];
 
   makeFlags = [ "BUILD_PATH=$(out)/bin" ];
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     description = "Simple hotkey daemon for macOS";
     homepage = https://github.com/koekeishiya/skhd;
     platforms = platforms.darwin;
-    maintainers = with maintainers; [ lnl7 periklis ];
+    maintainers = with maintainers; [ lnl7 periklis rvolosatovs ];
     license = licenses.mit;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a2d5784d0a6..34d8618b8cd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -821,7 +821,7 @@ in
   reattach-to-user-namespace = callPackage ../os-specific/darwin/reattach-to-user-namespace {};
 
   skhd = callPackage ../os-specific/darwin/skhd {
-    inherit (darwin.apple_sdk.frameworks) Carbon;
+    inherit (darwin.apple_sdk.frameworks) Carbon CoreAudio;
   };
 
   qes = callPackage ../os-specific/darwin/qes {
