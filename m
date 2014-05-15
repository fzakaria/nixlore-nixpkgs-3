From: "Aristid Breitkreuz" <aristidb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ori: enable orilocal
Date: Thu, 15 May 2014 21:02:00 +0000
Message-ID: <2663.patch.2e6c46ce36b2@nixpkgs.nixlore.dev>
In-Reply-To: <2663@nixpkgs.nixlore.dev>
References: <2663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2663/commits/2e6c46ce36b2006befeb9b6c7678f0af3e8355f9
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/ori/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/backup/ori/default.nix b/pkgs/tools/backup/ori/default.nix
index fe8b7dd4f0a5..d95716864c88 100644
--- a/pkgs/tools/backup/ori/default.nix
+++ b/pkgs/tools/backup/ori/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildPhase = ''
-    scons PREFIX=$out install
+    scons PREFIX=$out WITH_ORILOCAL=1 install
   '';
 
   installPhase = ":";
