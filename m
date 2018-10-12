From: "Yegor Timoshenko" <yegortimoshenko@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dnscrypt-proxy2: 2.0.15 -> 2.0.17
Date: Fri, 12 Oct 2018 21:41:12 +0000
Message-ID: <48289.patch.7606c28e8dad@nixpkgs.nixlore.dev>
In-Reply-To: <48289@nixpkgs.nixlore.dev>
References: <48289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48289/commits/7606c28e8dadf2093f16fd7e2f3b751e0ed8dde2
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/dnscrypt-proxy/2.x/default.nix | 21 +++++++------------
 pkgs/top-level/all-packages.nix               |  4 +---
 2 files changed, 9 insertions(+), 16 deletions(-)

diff --git a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
index cdf9c778838f..57873e8f97c8 100644
--- a/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
+++ b/pkgs/tools/networking/dnscrypt-proxy/2.x/default.nix
@@ -1,24 +1,19 @@
-{ stdenv, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoPackage, fetchzip }:
 
 buildGoPackage rec {
-  name = "dnscrypt-proxy2-${version}";
-  version = "2.0.15";
+  name = "dnscrypt-proxy-${version}";
+  version = "2.0.17";
 
   goPackagePath = "github.com/jedisct1/dnscrypt-proxy";
 
-  src = fetchFromGitHub {
-    owner = "jedisct1";
-    repo = "dnscrypt-proxy";
-    rev = "${version}";
-    sha256 = "0iwvndk1h550zmwhwablb0smv9n2l51hqbmzj354mcgi6frnx819";
+  src = fetchzip {
+    url = "https://${goPackagePath}/archive/${version}.tar.gz";
+    sha256 = "12mg1jbla2hyq44wq9009sqb0mzwq16wi8shafabwk0zf9s2944d";
   };
 
   meta = with stdenv.lib; {
-    description = "A tool that provides secure DNS resolution";
-
+    description = "DNS over HTTPS and DNSCrypt proxy";
     license = licenses.isc;
-    homepage = https://dnscrypt.info/;
-    maintainers = with maintainers; [ waynr ];
-    platforms = with platforms; unix;
+    maintainers = with maintainers; [ waynr yegortimoshenko ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cc5fb80c254..39cab0ae873b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2168,9 +2168,7 @@ with pkgs;
 
   dnscrypt-proxy = callPackage ../tools/networking/dnscrypt-proxy/1.x { };
 
-  dnscrypt-proxy2 = callPackage ../tools/networking/dnscrypt-proxy/2.x {
-    buildGoPackage = buildGo110Package;
-  };
+  dnscrypt-proxy2 = callPackage ../tools/networking/dnscrypt-proxy/2.x { };
 
   dnscrypt-wrapper = callPackage ../tools/networking/dnscrypt-wrapper { };
 
