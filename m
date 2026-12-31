From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] casync: switch to curlFull for scp support
Date: Thu, 31 Dec 2026 09:19:24 +0000
Message-ID: <609755.patch.87c61cb18d9e@nixpkgs.nixlore.dev>
In-Reply-To: <609755@nixpkgs.nixlore.dev>
References: <609755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609755/commits/87c61cb18d9ef3162414f53672260f0c16077728
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casync/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
index 0bd0fe6abf62..9d70a14e0d46 100644
--- a/pkgs/by-name/ca/casync/package.nix
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -8,7 +8,7 @@
   python3,
   sphinx,
   acl,
-  curl,
+  curlFull,
   libselinux,
   udev,
   xz,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     acl
-    curl
+    curlFull
     xz
     zstd
   ]
