From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/50] qradiolink: 0.5.0 -> 0.8.2-3
Date: Sun, 05 Apr 2020 21:49:30 +0000
Message-ID: <84401.patch.633546de4655@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/633546de465537aa32cc85ede4f034e1ad57bdbb
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qradiolink/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/radio/qradiolink/default.nix b/pkgs/applications/radio/qradiolink/default.nix
index 4c792811dc59..1c31023273de 100644
--- a/pkgs/applications/radio/qradiolink/default.nix
+++ b/pkgs/applications/radio/qradiolink/default.nix
@@ -4,18 +4,15 @@
 , libopus, libjpeg, protobuf, qwt, speex
 } :
 
-let
-  version = "0.5.0";
-
-in stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "qradiolink";
-  inherit version;
+  version = "0.8.2-3";
 
   src = fetchFromGitHub {
     owner = "kantooon";
     repo = "qradiolink";
     rev = version;
-    sha256 = "0xhg5zhjznmls5m3rhpk1qx0dipxmca12s85w15d0i7qwva2f1gi";
+    sha256 = "11r93i7w3a3iaamlj7bis57qk7p74iq7ffcbmi89ac3mcf425csj";
   };
 
   preBuild = ''
