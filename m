From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-lighthouse: 13.9.0 -> 13.9.1
Date: Wed, 30 Dec 2026 04:10:10 +0000
Message-ID: <609268.patch.9ea0f3280b22@nixpkgs.nixlore.dev>
In-Reply-To: <609268@nixpkgs.nixlore.dev>
References: <609268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609268/commits/9ea0f3280b22b43681079816d43f3b4883d26afe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-lighthouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-lighthouse/package.nix b/pkgs/by-name/go/google-lighthouse/package.nix
index 64e936d6247f..0776a5fa6003 100644
--- a/pkgs/by-name/go/google-lighthouse/package.nix
+++ b/pkgs/by-name/go/google-lighthouse/package.nix
@@ -13,18 +13,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-lighthouse";
-  version = "13.9.0";
+  version = "13.9.1";
 
   src = fetchFromGitHub {
     owner = "GoogleChrome";
     repo = "lighthouse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ih2cVD7kjnHYpbTf+Q037RfiaT7it0k9QuArazX+fS0=";
+    hash = "sha256-HDWbEu8MDEGNeZP+84QGeCvPnNkb8npGz9rlKnK8eek=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-9gnBo3H9xyUAGBtOYirHzjGSBeoH0826z1so9VEjTLE=";
+    hash = "sha256-gBSrcjQnjXDeiuDzNM8RKxf61cBFRZ+iojethO0uKZw=";
   };
 
   yarnBuildScript = "build-report";
