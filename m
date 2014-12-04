From: "Jascha Geerds" <jg@ekby.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qtox: Fix installPhase
Date: Thu, 04 Dec 2014 02:13:10 +0000
Message-ID: <5217.patch.c81575eae159@nixpkgs.nixlore.dev>
In-Reply-To: <5217@nixpkgs.nixlore.dev>
References: <5217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5217/commits/c81575eae159f5f0ecb6ee7d8ac5ed1f35f06f68
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/instant-messengers/qtox/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
index 00cf1b9adae7..7f5757e68b44 100644
--- a/pkgs/applications/networking/instant-messengers/qtox/default.nix
+++ b/pkgs/applications/networking/instant-messengers/qtox/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   configurePhase = "qmake";
 
   installPhase = ''
-    mkdir $out/bin
+    mkdir -p $out/bin
     cp qtox $out/bin
   '';
 
