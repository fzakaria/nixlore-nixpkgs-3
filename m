From: "AStephan" <alex.stephan@usd.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libretls: drop
Date: Tue, 29 Dec 2026 00:14:29 +0000
Message-ID: <608741.patch.1f694d2593d7@nixpkgs.nixlore.dev>
In-Reply-To: <608741@nixpkgs.nixlore.dev>
References: <608741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608741/commits/1f694d2593d7cab138c71f5c8a3b59095da4a962
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretls/package.nix | 43 ----------------------------
 1 file changed, 43 deletions(-)
 delete mode 100644 pkgs/by-name/li/libretls/package.nix

diff --git a/pkgs/by-name/li/libretls/package.nix b/pkgs/by-name/li/libretls/package.nix
deleted file mode 100644
index 83458085b9e6..000000000000
--- a/pkgs/by-name/li/libretls/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchgit,
-  autoreconfHook,
-  libtool,
-  openssl,
-  pkg-config,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libretls";
-  version = "3.8.1";
-
-  src = fetchgit {
-    url = "https://git.causal.agency/libretls";
-    tag = finalAttrs.version;
-    hash = "sha256-cFu9v8vOkfvIj/OfD0Er3n+gbH1h1CHOHA6a0pJuwXY=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    libtool
-  ];
-
-  autoreconfFlags = [
-    "--force"
-    "--install"
-  ];
-
-  buildInputs = [ openssl ];
-
-  strictDeps = true;
-
-  meta = {
-    description = "Libtls for OpenSSL";
-    homepage = "https://git.causal.agency/libretls/about/";
-    changelog = "https://git.causal.agency/libretls/tag/?h=${finalAttrs.version}";
-    license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ mtrsk ];
-  };
-})
