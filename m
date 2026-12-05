From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/28] sequoia-sq: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:32 +0000
Message-ID: <598119.patch.0a9523cfa46a@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/0a9523cfa46aeaa7ed9b0bee2c1c4cea339755cb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sq/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sq/package.nix b/pkgs/by-name/se/sequoia-sq/package.nix
index edc6fb5b6407..f40ce7ee2c2c 100644
--- a/pkgs/by-name/se/sequoia-sq/package.nix
+++ b/pkgs/by-name/se/sequoia-sq/package.nix
@@ -1,7 +1,6 @@
 {
   fetchFromGitLab,
   lib,
-  nettle_3,
   nix-update-script,
   rustPlatform,
   pkg-config,
@@ -40,10 +39,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     openssl
     sqlite
-    nettle_3
   ];
 
-  buildFeatures = [ "dane-client" ];
+  # Disable Nettle in favor of OpenSSL's PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "crypto-openssl"
+    "dane-client"
+  ];
 
   # Needed for tests to be able to create a ~/.local/share/sequoia directory
   # Needed for avoiding "OpenSSL error" since 1.2.0
