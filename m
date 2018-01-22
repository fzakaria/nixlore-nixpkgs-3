From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] xar: pin to OpenSSL 1.0.x
Date: Mon, 22 Jan 2018 08:25:03 +0000
Message-ID: <34134.patch.329e8cb1270e@nixpkgs.nixlore.dev>
In-Reply-To: <34134@nixpkgs.nixlore.dev>
References: <34134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34134/commits/329e8cb1270e5ff5828857cb4493989f95e9b55b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 97e309e11bf8..570a2b302314 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5231,7 +5231,7 @@ with pkgs;
 
   unrar = callPackage ../tools/archivers/unrar { };
 
-  xar = callPackage ../tools/compression/xar { };
+  xar = callPackage ../tools/compression/xar { openssl = openssl_1_0_2; };
 
   xarchive = callPackage ../tools/archivers/xarchive { };
 
