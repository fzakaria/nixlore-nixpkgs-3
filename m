From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] sequoia-wot: pin nettle_3
Date: Sat, 12 Dec 2026 15:19:26 +0000
Message-ID: <601400.patch.97f07cca48bd@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/97f07cca48bd81b5ee19d09af8983f6b21c189c4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151926.rGiIVD49CBiTeLEnIfRKwNUg73WHaXBtB10uU6R8sfc@z>

---
 pkgs/by-name/se/sequoia-wot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
index a93d6d031ad5..5254931f5c1a 100644
--- a/pkgs/by-name/se/sequoia-wot/package.nix
+++ b/pkgs/by-name/se/sequoia-wot/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitLab,
   installShellFiles,
   pkg-config,
-  nettle,
+  nettle_3,
   openssl,
   sqlite,
   gnupg,
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     sqlite
   ]
   ++ lib.optionals (!stdenv.targetPlatform.isWindows) [
-    nettle
+    nettle_3
   ];
 
   buildFeatures = [
