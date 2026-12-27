From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logseq-og: fix build by pinning to NodeJS 24
Date: Sun, 27 Dec 2026 23:19:06 +0000
Message-ID: <608266.patch.0bd036e47fc0@nixpkgs.nixlore.dev>
In-Reply-To: <608266@nixpkgs.nixlore.dev>
References: <608266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608266/commits/0bd036e47fc00edb9c268a2e8c8aaec4b818ba79
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logseq-og/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/logseq-og/package.nix b/pkgs/by-name/lo/logseq-og/package.nix
index 801294bffa85..6b5813e1ac89 100644
--- a/pkgs/by-name/lo/logseq-og/package.nix
+++ b/pkgs/by-name/lo/logseq-og/package.nix
@@ -14,7 +14,7 @@
   darwin,
   makeDesktopItem,
   makeWrapper,
-  nodejs-slim,
+  nodejs-slim_24,
   removeReferencesTo,
   yarnBuildHook,
   yarnConfigHook,
@@ -27,6 +27,7 @@
 
 let
   electron = electron_43;
+  nodejs-slim = nodejs-slim_24;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "logseq-og";
