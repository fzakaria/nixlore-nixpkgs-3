From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "openssl: 1.1.1d -> 1.1.1e"
Date: Thu, 19 Mar 2020 09:16:01 +0000
Message-ID: <82928.patch.49eed3ad62ce@nixpkgs.nixlore.dev>
In-Reply-To: <82928@nixpkgs.nixlore.dev>
References: <82928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82928/commits/49eed3ad62cee66247956ffaa996c68099227710
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 41f148415f3aca7883b95a8d63ead8146bf4451e.

openssl 1.1.1e introduces breaking changes in its EOF handling.
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index e2471ce82a0c..e4adde714216 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -143,8 +143,8 @@ in {
   };
 
   openssl_1_1 = common {
-    version = "1.1.1e";
-    sha256 = "1gnwlri1dphr5wdzmg9vlhkh6aq2yqgpfkpmffzwjlfb26n62kv9";
+    version = "1.1.1d";
+    sha256 = "1whinyw402z3b9xlb3qaxv4b9sk4w1bgh9k0y8df1z4x3yy92fhy";
     patches = [
       ./1.1/nix-ssl-cert-file.patch
 
