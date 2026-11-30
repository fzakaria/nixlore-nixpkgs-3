From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] cvc5: 1.4.2 -> 1.5.0
Date: Mon, 30 Nov 2026 18:24:44 +0000
Message-ID: <595697.patch.e52741239966@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697/commits/e52741239966fddbf375bc24e848b14c2932eec4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/cv/cvc5/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cv/cvc5/package.nix b/pkgs/by-name/cv/cvc5/package.nix
index 19b4bf870d73..79eb1d624c3d 100644
--- a/pkgs/by-name/cv/cvc5/package.nix
+++ b/pkgs/by-name/cv/cvc5/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cvc5";
-  version = "1.4.2";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "cvc5";
     repo = "cvc5";
     tag = "cvc5-${finalAttrs.version}";
-    hash = "sha256-GhqYYTbn0mh/EjoXy9ovKWRtFXYoeuHGp0KuYvfwH7w=";
+    hash = "sha256-rGtvNxCRoW8gNLVjwXDaY3IAps0j3rY7kPndJCbyWcw=";
   };
 
   __structuredAttrs = true;
@@ -80,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-performance theorem prover and SMT solver";
     mainProgram = "cvc5";
     homepage = "https://cvc5.github.io";
+    changelog = "https://github.com/cvc5/cvc5/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ shadaj ];
