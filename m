From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-lighthouse: 13.7.0 -> 13.9.0
Date: Thu, 17 Dec 2026 19:58:46 +0000
Message-ID: <603905.patch.2ea78a11468e@nixpkgs.nixlore.dev>
In-Reply-To: <603905@nixpkgs.nixlore.dev>
References: <603905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603905/commits/2ea78a11468e43be60b83ead15953ec287aa1fa5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-lighthouse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-lighthouse/package.nix b/pkgs/by-name/go/google-lighthouse/package.nix
index 64f7d0a621c2..64e936d6247f 100644
--- a/pkgs/by-name/go/google-lighthouse/package.nix
+++ b/pkgs/by-name/go/google-lighthouse/package.nix
@@ -13,18 +13,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "google-lighthouse";
-  version = "13.7.0";
+  version = "13.9.0";
 
   src = fetchFromGitHub {
     owner = "GoogleChrome";
     repo = "lighthouse";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pDtB0vFXRS6UBuLqqf13qMoNvMfW5eNl8CpGMk2tIpE=";
+    hash = "sha256-ih2cVD7kjnHYpbTf+Q037RfiaT7it0k9QuArazX+fS0=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     yarnLock = "${finalAttrs.src}/yarn.lock";
-    hash = "sha256-90kT+uIxQidTBFfSOwu01V+ry9YT41d8KL9ZWnGsPcE=";
+    hash = "sha256-9gnBo3H9xyUAGBtOYirHzjGSBeoH0826z1so9VEjTLE=";
   };
 
   yarnBuildScript = "build-report";
