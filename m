From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] sequoia-git: use OpenSSL crypto backend
Date: Sat, 05 Dec 2026 22:12:46 +0000
Message-ID: <598119.patch.aa539fe130f4@nixpkgs.nixlore.dev>
In-Reply-To: <598119@nixpkgs.nixlore.dev>
References: <598119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598119/commits/aa539fe130f4b414a13632af7213a6420577a19c
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-git/package.nix | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-git/package.nix b/pkgs/by-name/se/sequoia-git/package.nix
index afd298a3a134..90c1996c23bf 100644
--- a/pkgs/by-name/se/sequoia-git/package.nix
+++ b/pkgs/by-name/se/sequoia-git/package.nix
@@ -4,8 +4,8 @@
   libgit2,
   rustPlatform,
   fetchFromGitLab,
+  fetchpatch,
   openssl,
-  nettle_3,
   sqlite,
   pkg-config,
   installShellFiles,
@@ -26,16 +26,28 @@ rustPlatform.buildRustPackage (final: {
     hash = "sha256-5NLzT0l/yCYcOIcI9Eu3CFgSzGriTzwqxFCGoRIRvlE=";
   };
 
-  cargoHash = "sha256-rsMmWUQtFiQ37mK/jmy7um0a7j0TAM8vJ4mXHSIrQQM=";
+  cargoHash = "sha256-zLfNMdSzvwkp1eCoNUjb5qWvwmLqOBjo3Kk6xtcWvBg=";
+
+  cargoPatches = [
+    # Add a Cargo feature for the OpenSSL backend
+    # https://gitlab.com/sequoia-pgp/sequoia-git/-/merge_requests/126
+    (fetchpatch {
+      url = "https://gitlab.com/sequoia-pgp/sequoia-git/-/commit/560f67e72c0a38f9b48f197e40cabd498a984274.patch";
+      hash = "sha256-YwqC0554nYS3MBslky79rpd5ii7sich1A/HrDOIjixE=";
+    })
+  ];
 
   buildInputs = [
     aws-lc
     libgit2
     openssl.dev
-    nettle_3.dev
     sqlite.dev
   ];
 
+  # Disable Nettle in favor of OpenSSL's PQC support
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "crypto-openssl" ];
+
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
