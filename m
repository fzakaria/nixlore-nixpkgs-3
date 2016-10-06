From: "Kranium Gikos Mendoza" <kranium@gikos.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/85] ggz_base_libs: fix build (#18212)
Date: Thu, 06 Oct 2016 05:48:56 +0000
Message-ID: <19284.patch.eaf1e4c0281a@nixpkgs.nixlore.dev>
In-Reply-To: <19284@nixpkgs.nixlore.dev>
References: <19284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19284/commits/eaf1e4c0281a24f48b8a6efdf70617241b415a52
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 29e1fb98a22b846a82e5ec4cc5dbf3e487e41c45)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/development/libraries/ggz_base_libs/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ggz_base_libs/default.nix b/pkgs/development/libraries/ggz_base_libs/default.nix
index 631160487d8e..6003c5ea33ea 100644
--- a/pkgs/development/libraries/ggz_base_libs/default.nix
+++ b/pkgs/development/libraries/ggz_base_libs/default.nix
@@ -12,8 +12,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ intltool openssl expat libgcrypt ];
 
+  patchPhase = ''
+    substituteInPlace configure \
+      --replace "/usr/local/ssl/include" "${openssl.dev}/include" \
+      --replace "/usr/local/ssl/lib" "${openssl.out}/lib"
+  '';
+
   configureFlags = [
-    "--with-ssl-dir=${openssl.dev}/"
     "--with-tls"
   ];
 
