From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qq: fix build by adding nettle_3
Date: Fri, 25 Dec 2026 08:32:22 +0000
Message-ID: <607145.patch.d997acb03a73@nixpkgs.nixlore.dev>
In-Reply-To: <607145@nixpkgs.nixlore.dev>
References: <607145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607145/commits/d997acb03a73716e896cdefa32b83b870f6b2754
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/linux.nix   | 2 ++
 pkgs/by-name/qq/qq/package.nix | 1 +
 2 files changed, 3 insertions(+)

diff --git a/pkgs/by-name/qq/qq/linux.nix b/pkgs/by-name/qq/qq/linux.nix
index 8e04da4429ca..4a9167ed2274 100644
--- a/pkgs/by-name/qq/qq/linux.nix
+++ b/pkgs/by-name/qq/qq/linux.nix
@@ -19,6 +19,7 @@
   libgcrypt,
   libkrb5,
   libgbm,
+  nettle_3,
   nss,
   libxdamage,
   libssh2,
@@ -59,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgcrypt
     libkrb5
     libgbm
+    nettle_3
     nss
     libxdamage
   ];
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 525bb18ce1f0..39e21c557991 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -29,6 +29,7 @@
   libssh2,
   libuuid,
   libxdamage,
+  nettle_3,
   nss,
   systemdLibs,
 
