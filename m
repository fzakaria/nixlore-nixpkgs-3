From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ecapture: fix build
Date: Thu, 24 Dec 2026 10:58:24 +0000
Message-ID: <606856.patch.9b1dff12afbe@nixpkgs.nixlore.dev>
In-Reply-To: <606856@nixpkgs.nixlore.dev>
References: <606856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606856/commits/9b1dff12afbe8308bde1fd5b5913725bf5487416
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecapture/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ec/ecapture/package.nix b/pkgs/by-name/ec/ecapture/package.nix
index 5deea8e1531c..7edc31531bd6 100644
--- a/pkgs/by-name/ec/ecapture/package.nix
+++ b/pkgs/by-name/ec/ecapture/package.nix
@@ -21,7 +21,15 @@
   withNonBTF ? false,
   kernel ? null,
 }:
-
+let
+  libpcap' = libpcap.overrideAttrs (previousAttrs: {
+    configureFlags = previousAttrs.configureFlags ++ [
+      "--without-libnl"
+       # libibverbs does not have a static library and it causes linker errors here
+      "--disable-rdma"
+    ];
+  });
+in
 buildGoModule rec {
   pname = "ecapture";
   version = "1.5.2";
@@ -42,12 +50,9 @@ buildGoModule rec {
     go-bindata
   ];
 
-  newlibpcap = libpcap.overrideAttrs (previousAttrs: {
-    configureFlags = previousAttrs.configureFlags ++ [ "--without-libnl" ];
-  });
 
   buildInputs = [
-    newlibpcap
+    libpcap'
     glibc.static
     glibc
   ];
