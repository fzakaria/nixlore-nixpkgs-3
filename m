From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] curl: downgrade scp support to curlFull
Date: Thu, 31 Dec 2026 09:19:25 +0000
Message-ID: <609755.patch.05665ef0023d@nixpkgs.nixlore.dev>
In-Reply-To: <609755@nixpkgs.nixlore.dev>
References: <609755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609755/commits/05665ef0023d66190c56cfa8130b436dd5d139d1
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curlFull/package.nix    | 2 ++
 pkgs/by-name/cu/curlMinimal/package.nix | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/curlFull/package.nix b/pkgs/by-name/cu/curlFull/package.nix
index fc2f28202147..5b5562b04828 100644
--- a/pkgs/by-name/cu/curlFull/package.nix
+++ b/pkgs/by-name/cu/curlFull/package.nix
@@ -1,5 +1,6 @@
 {
   curl,
+  stdenv,
   ...
 }@args:
 
@@ -8,6 +9,7 @@ curl.override (
     c-aresSupport = true;
     ldapSupport = true;
     gsaslSupport = true;
+    scpSupport = !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin;
   }
   // removeAttrs args [ "curl" ]
 )
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index c1df737cb35b..f3029d1dd38f 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -47,7 +47,7 @@
   openssl,
   pslSupport ? false,
   libpsl,
-  scpSupport ? zlibSupport && !stdenv.hostPlatform.isSunOS && !stdenv.hostPlatform.isCygwin,
+  scpSupport ? false,
   libssh2,
   rustlsSupport ? false,
   rustls-ffi,
