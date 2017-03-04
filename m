From: "Guanpeng Xu" <herberteuler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxychains: build with -ldl
Date: Sat, 04 Mar 2017 09:05:39 +0000
Message-ID: <23475.patch.539621f2ef5c@nixpkgs.nixlore.dev>
In-Reply-To: <23475@nixpkgs.nixlore.dev>
References: <23475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23475/commits/539621f2ef5c096b4fe3a3ddc17290e367c3e110
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/proxychains/add-ldl.patch | 12 ++++++++++++
 pkgs/tools/networking/proxychains/default.nix   |  5 +----
 2 files changed, 13 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/tools/networking/proxychains/add-ldl.patch

diff --git a/pkgs/tools/networking/proxychains/add-ldl.patch b/pkgs/tools/networking/proxychains/add-ldl.patch
new file mode 100644
index 000000000000..09ce68600706
--- /dev/null
+++ b/pkgs/tools/networking/proxychains/add-ldl.patch
@@ -0,0 +1,12 @@
+diff -Naur old-proxychains-proxychains-4.2.0/configure proxychains-proxychains-4.2.0/configure
+--- old-proxychains-proxychains-4.2.0/configure	2012-08-10 06:36:29.000000000 +0800
++++ proxychains-proxychains-4.2.0/configure	2017-03-01 01:01:54.851866688 +0800
+@@ -101,7 +101,7 @@
+ fi
+ 
+ if islinux ; then 
+-    echo LD_SET_SONAME=-ldl
++    echo LD_SET_SONAME=-ldl -Wl,-soname=>>config.mak
+ fi
+ 
+ if isbsd ; then 
diff --git a/pkgs/tools/networking/proxychains/default.nix b/pkgs/tools/networking/proxychains/default.nix
index 36d0150a49b5..689ea8e295cb 100644
--- a/pkgs/tools/networking/proxychains/default.nix
+++ b/pkgs/tools/networking/proxychains/default.nix
@@ -10,10 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "015skh3z1jmm8kxbm3nkqv1w56kcvabdmcbmpwzywxr4xnh3x3pc";
   };
 
-  postPatch = ''
-    # Temporary work-around; most likely fixed by next upstream release
-    sed -i Makefile -e '/-lpthread/a LDFLAGS+=-ldl'
-  '';
+  patches = [ ./add-ldl.patch ];
 
   meta = {
     description = "Proxifier for SOCKS proxies";
