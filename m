From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailcatcher: do not override phases
Date: Sat, 01 Jul 2017 21:53:46 +0000
Message-ID: <27024.patch.19cd9f557fa5@nixpkgs.nixlore.dev>
In-Reply-To: <27024@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024/commits/19cd9f557fa58e80f6a733f8a34c0c5aa65b66fb
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/mailcatcher/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/mailcatcher/default.nix b/pkgs/development/web/mailcatcher/default.nix
index 7b19d02103dc..49c5c4d81af1 100644
--- a/pkgs/development/web/mailcatcher/default.nix
+++ b/pkgs/development/web/mailcatcher/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ makeWrapper ];
 
-  phases = ["installPhase"];
+  unpackPhase = ":";
 
   installPhase = ''
     mkdir -p $out/bin
