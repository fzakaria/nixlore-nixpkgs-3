From: "Tim Digel" <tim.digel@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asterisk: 15.3.0 -> 15.6.1 & 13.20.0 -> 13.23.1
Date: Fri, 19 Oct 2018 13:14:47 +0000
Message-ID: <48709.patch.da46354b44ea@nixpkgs.nixlore.dev>
In-Reply-To: <48709@nixpkgs.nixlore.dev>
References: <48709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48709/commits/da46354b44eafa85d50c98454213793e3cc6ecf8
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/asterisk/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
index b2b681bcc8bd..9e77ec2880cd 100644
--- a/pkgs/servers/asterisk/default.nix
+++ b/pkgs/servers/asterisk/default.nix
@@ -70,8 +70,8 @@ let
   };
 
   pjproject-27 = fetchurl {
-    url = http://www.pjsip.org/release/2.7.1/pjproject-2.7.1.tar.bz2;
-    sha256 = "09ii5hgl5s7grx4fiimcl3s77i385h7b3kwpfa2q0arbl1ibryjr";
+    url = http://www.pjsip.org/release/2.7.2/pjproject-2.7.2.tar.bz2;
+    sha256 = "0wiph6g51wanzwjjrpwsz63amgvly8g08jz033gnwqmppa584b4w";
   };
 
   mp3-202 = fetchsvn {
@@ -84,19 +84,19 @@ in
 {
 
   asterisk-lts = common {
-    version = "13.20.0";
-    sha256 = "a3d6d953f844867ea11e0be22ee6225049cd4f5870df6ab23454623bcfbc94d5";
+    version = "13.23.1";
+    sha256 = "c772acbfdddb9250bfe07f7e20a7efb6a79a6c123832727429486c78d44fc78c";
     externals = {
-      "externals_cache/pjproject-2.7.1.tar.bz2" = pjproject-27;
+      "externals_cache/pjproject-2.7.2.tar.bz2" = pjproject-27;
       "addons/mp3" = mp3-202;
     };
   };
 
   asterisk-stable = common {
-    version = "15.3.0";
-    sha256 = "f424f89f23b72f267ff9baab82d449bebbbf00c54e54fcd06b8fca13788b012c";
+    version = "15.6.1";
+    sha256 = "9cb86585fb4efcd86423fa7586e55d9d3c74fda43a2e0b1b9c9eb3742df73155";
     externals = {
-      "externals_cache/pjproject-2.7.1.tar.bz2" = pjproject-27;
+      "externals_cache/pjproject-2.7.2.tar.bz2" = pjproject-27;
       "addons/mp3" = mp3-202;
     };
   };
