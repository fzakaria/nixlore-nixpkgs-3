From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnscrypt-proxy2: 2.0.15 -> 2.0.20
Date: Thu, 14 Mar 2019 05:49:19 +0000
Message-ID: <57623.patch.b14c96de03f4@nixpkgs.nixlore.dev>
In-Reply-To: <57623@nixpkgs.nixlore.dev>
References: <57623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57623/commits/b14c96de03f470871e5663794d9e02bd1f2349b1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.20
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.19
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.18
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.17
https://github.com/jedisct1/dnscrypt-proxy/releases/tag/2.0.16

Also, no need to pin to an old version of Go anymore.
---
 pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix                      | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
index cdf9c778838f..abacc1434d35 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "dnscrypt-proxy2-${version}";
-  version = "2.0.15";
+  version = "2.0.20";
 
   goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
 
@@ -10,7 +10,7 @@ buildGoPackage rec {
     owner = "jedisct1";
     repo = "dnscrypt-proxy";
     rev = "${version}";
-    sha256 = "0iwvndk1h550zmwhwablb0smv9n2l51hqbmzj354mcgi6frnx819";
+    sha256 = "07nj6bi1ylck8ncll75mszbdqhmhflnc4daxanyylhbjv2qz5y2l";
   };
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e8cf2cf8db96..9804f0d7666e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2284,9 +2284,7 @@ in
 
   dnscrypt-proxy = callPackage ../tools/networking/dnscrypt-proxy/1.x { };
 
-  dnscrypt-proxy2 = callPackage ../tools/networking/dnscrypt-proxy/2.x {
-    buildGoPackage = buildGo110Package;
-  };
+  dnscrypt-proxy2 = callPackage ../tools/networking/dnscrypt-proxy/2.x { };
 
   dnscrypt-wrapper = callPackage ../tools/networking/dnscrypt-wrapper { };
 
