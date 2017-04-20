From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] darwin stdenv: cctools override needs to go away when targetPlatform changes
Date: Thu, 20 Apr 2017 00:50:54 +0000
Message-ID: <25047.patch.d5160b35cc48@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047/commits/d5160b35cc48ae46ebd65a8360683b6e11e33beb
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 03a815109c25..5ea14a13dde0 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -266,7 +266,9 @@ in rec {
     };
 
     darwin = super.darwin // {
-      inherit (darwin) dyld ICU Libsystem cctools libiconv;
+      inherit (darwin) dyld ICU Libsystem libiconv;
+    } // lib.optionalAttrs (super.targetPlatform == localSystem) {
+      inherit (darwin) cctools;
     };
   } // lib.optionalAttrs (super.targetPlatform == localSystem) {
     # Need to get rid of these when cross-compiling.
