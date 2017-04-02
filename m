From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] Fix unpack errors on OSX
Date: Sun, 02 Apr 2017 22:23:19 +0000
Message-ID: <24578.patch.6ea6ded135ab@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/6ea6ded135ab56522325d137849bba8fa5b4d839
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-linux-api-headers/default.nix     | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index 54c65a571877..dbb37db24eb6 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -18,7 +18,11 @@ stdenv.mkDerivation rec {
   phases = [ "unpackPhase" "installPhase" ];
 
   unpackCmd = ''
-    ar x $curSrc
+    if [[ $OSTYPE == "darwin"* ]]; then
+        tar xf $curSrc
+    else 
+        ar x $curSrc
+    fi
     tar xf data.tar.gz
   '';
 
