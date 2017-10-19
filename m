From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fixed whitespace.
Date: Thu, 19 Oct 2017 06:27:19 +0000
Message-ID: <30568.patch.5e21db46dfe5@nixpkgs.nixlore.dev>
In-Reply-To: <30568@nixpkgs.nixlore.dev>
References: <30568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30568/commits/5e21db46dfe50a55a0bb929342dedbc80beda565
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/theft/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/theft/default.nix b/pkgs/development/libraries/theft/default.nix
index 345401dfa760..a0110c5f22b2 100644
--- a/pkgs/development/libraries/theft/default.nix
+++ b/pkgs/development/libraries/theft/default.nix
@@ -17,9 +17,7 @@ stdenv.mkDerivation rec {
   checkTarget = "test";
   
   installFlags = [ "PREFIX=$(out)" ];
-  postInstall = ''
-      install -m644 vendor/greatest.h $out/include/
-    '';
+  postInstall = "install -m644 vendor/greatest.h $out/include/";
   
   meta = {
     description = "A C library for property-based testing";
