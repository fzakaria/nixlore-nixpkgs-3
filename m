From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eschalot: nitpicks
Date: Fri, 09 Feb 2018 18:24:05 +0000
Message-ID: <34773.patch.b272f997c554@nixpkgs.nixlore.dev>
In-Reply-To: <34773@nixpkgs.nixlore.dev>
References: <34773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34773/commits/b272f997c5544101ee5a208e1679026c8668983e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/eschalot/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/eschalot/default.nix b/pkgs/tools/security/eschalot/default.nix
index b4e74a4652de..d628a28023a4 100644
--- a/pkgs/tools/security/eschalot/default.nix
+++ b/pkgs/tools/security/eschalot/default.nix
@@ -15,8 +15,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ openssl ];
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp eschalot worgen $out/bin
+    install -D -t $out/bin eschalot worgen
   '';
 
   meta = with stdenv.lib; {
