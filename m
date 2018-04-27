From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubiks: fix build
Date: Fri, 27 Apr 2018 15:56:14 +0000
Message-ID: <39608.patch.a0076a4fb6c2@nixpkgs.nixlore.dev>
In-Reply-To: <39608@nixpkgs.nixlore.dev>
References: <39608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39608/commits/a0076a4fb6c2a95fe33edfe99b4acc1dbee63f10
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/rubiks/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/math/rubiks/default.nix b/pkgs/development/libraries/science/math/rubiks/default.nix
index 5b20948686b4..fe448106b15d 100644
--- a/pkgs/development/libraries/science/math/rubiks/default.nix
+++ b/pkgs/development/libraries/science/math/rubiks/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   buildPhase = "true";
 
   installFlags = [
-    "PREFIX=$out"
+    "PREFIX=$(out)"
   ];
 
   patches = [
