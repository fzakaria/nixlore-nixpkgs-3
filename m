From: "Wei-Ming Yang" <rick68@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] softether: fix some typos
Date: Wed, 19 Aug 2015 08:20:34 +0000
Message-ID: <9335.patch.0507b72edf07@nixpkgs.nixlore.dev>
In-Reply-To: <9335@nixpkgs.nixlore.dev>
References: <9335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9335/commits/0507b72edf07255b8389b9c92eb0ec9a986e8939
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/softether.nix | 4 ++--
 pkgs/servers/softether/default.nix              | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/softether.nix b/nixos/modules/services/networking/softether.nix
index dc6d67042f15..4e14142e4c21 100644
--- a/nixos/modules/services/networking/softether.nix
+++ b/nixos/modules/services/networking/softether.nix
@@ -27,7 +27,7 @@ in
           type = types.bool;
           default = false;
           description = ''
-            Whether to enable the SoftEther VPN Bridge.
+            Whether to enable the SoftEther VPN Server.
           '';
       };
 
@@ -89,7 +89,7 @@ in
       ];
 
       jobs.softether = {
-        description = "SoftEther VPN services initail job";
+        description = "SoftEther VPN services initial job";
         startOn = "started network-interfaces";
         preStart = ''
           for d in vpnserver vpnbridge vpnclient vpncmd; do
diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
index 4e6c460a804f..080a544ead18 100644
--- a/pkgs/servers/softether/default.nix
+++ b/pkgs/servers/softether/default.nix
@@ -15,12 +15,12 @@ in
 stdenv.mkDerivation rec {
   name = "softether-${version}";
   version = "4.18";
-  revision = "9570";
-  releaseDate = "2015.07.26";
+  build = "9570";
+  compiledDate = "2015.07.26";
   dataDir = "/var/lib/softether";
 
   src = fetchurl {
-    url = "http://www.softether-download.com/files/softether/v${version}-${revision}-rtm-${releaseDate}-tree/Source_Code/softether-src-v${version}-${revision}-rtm.tar.gz";
+    url = "http://www.softether-download.com/files/softether/v${version}-${build}-rtm-${compiledDate}-tree/Source_Code/softether-src-v${version}-${build}-rtm.tar.gz";
     sha256 = "585d61e524d3cad90806cbeb52ebe54b5144359e6c44676e8e7fb5683ffd4574";
   };
 
