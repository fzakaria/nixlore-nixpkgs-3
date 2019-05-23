From: =?utf-8?q?J=C3=B6rn_Gersdorf?= <j0xaf@j0xaf.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kind: start Version with digit
Date: Thu, 23 May 2019 15:04:00 +0000
Message-ID: <61964.patch.c0ea072faf9b@nixpkgs.nixlore.dev>
In-Reply-To: <61964@nixpkgs.nixlore.dev>
References: <61964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61964/commits/c0ea072faf9b1a55582ea0f4e0b44165b5f71cbe
X-GitHub-Login: j0xaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: lewo <lewo@abesis.fr>
---
 pkgs/development/tools/kind/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
index 190728c68170..3a2040e712a9 100644
--- a/pkgs/development/tools/kind/default.nix
+++ b/pkgs/development/tools/kind/default.nix
@@ -4,10 +4,10 @@ with stdenv.lib;
 
 buildGoPackage rec {
   name = "kind-${version}";
-  version = "v0.3.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
-    rev    = "${version}";
+    rev    = "v${version}";
     owner  = "kubernetes-sigs";
     repo   = "kind";
     sha256 = "1azl5knw1n7g42xp92r9k7y4rzwp9xx0spcldszrpry2v4lmc5sb";
