From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_11: check if we still need to set CC
Date: Thu, 22 Nov 2018 12:17:19 +0000
Message-ID: <50914.patch.35fe7a28e1af@nixpkgs.nixlore.dev>
In-Reply-To: <50914@nixpkgs.nixlore.dev>
References: <50914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50914/commits/35fe7a28e1afd9506c8738144320b1c053028660
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.11.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/compilers/go/1.11.nix b/pkgs/development/compilers/go/1.11.nix
index 30875cfeed81..c47ff9744315 100644
--- a/pkgs/development/compilers/go/1.11.nix
+++ b/pkgs/development/compilers/go/1.11.nix
@@ -148,10 +148,6 @@ stdenv.mkDerivation rec {
   # Hopefully avoids test timeouts on Hydra
   GO_TEST_TIMEOUT_SCALE = 3;
 
-  # The go build actually checks for CC=*/clang and does something different, so we don't
-  # just want the generic `cc` here.
-  CC = if stdenv.isDarwin then "clang" else "cc";
-
   configurePhase = ''
     # Indicate that we are running on build infrastructure
     # Some tests assume things like home directories and users exists
