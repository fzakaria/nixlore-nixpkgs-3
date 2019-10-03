From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Revert "zbar: Use multiple outputs"
Date: Thu, 03 Oct 2019 14:12:23 +0000
Message-ID: <70325.patch.686237e0a4b8@nixpkgs.nixlore.dev>
In-Reply-To: <70325@nixpkgs.nixlore.dev>
References: <70325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70325/commits/686237e0a4b8c491dde135567f28df3951576485
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 3837059961e057cd49921a7ad755410be6ea8a13.
---
 pkgs/tools/graphics/zbar/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/graphics/zbar/default.nix b/pkgs/tools/graphics/zbar/default.nix
index 63388b41dab1..503461018abb 100644
--- a/pkgs/tools/graphics/zbar/default.nix
+++ b/pkgs/tools/graphics/zbar/default.nix
@@ -17,8 +17,6 @@ in stdenv.mkDerivation rec {
     sha256 = "0hlxakpyjg4q9hp7yp3har1n78341b4knwyll28hn48vykg28pza";
   };
 
-  outputs = [ "out" "dev" ];
-
   nativeBuildInputs = [ pkgconfig xmlto autoreconfHook docbook_xsl ];
 
   buildInputs = [
