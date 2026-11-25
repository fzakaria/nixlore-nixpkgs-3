From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ccache: respect /etc/ccache.conf
Date: Wed, 25 Nov 2026 05:03:53 +0000
Message-ID: <592824.patch.692bf1dfb51b@nixpkgs.nixlore.dev>
In-Reply-To: <592824@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824/commits/692bf1dfb51bce6910585ca700f44a669f8233f1
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccache/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cc/ccache/package.nix b/pkgs/by-name/cc/ccache/package.nix
index 06aae208b92c..b297f62fc15f 100644
--- a/pkgs/by-name/cc/ccache/package.nix
+++ b/pkgs/by-name/cc/ccache/package.nix
@@ -84,7 +84,10 @@ stdenv.mkDerivation (finalAttrs: {
     zstd
   ];
 
-  cmakeFlags = lib.optional (!finalAttrs.finalPackage.doCheck) "-DENABLE_TESTING=OFF";
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_SYSCONFDIR=/etc"
+  ]
+  ++ lib.optional (!finalAttrs.finalPackage.doCheck) "-DENABLE_TESTING=OFF";
 
   doCheck = true;
 
