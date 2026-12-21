From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] geteltorito: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:54:10 +0000
Message-ID: <605551.patch.dc6a5638b018@nixpkgs.nixlore.dev>
In-Reply-To: <605551@nixpkgs.nixlore.dev>
References: <605551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605551/commits/dc6a5638b0182bd2672cb855e0d2de4a0e226829
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ge/geteltorito/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ge/geteltorito/package.nix b/pkgs/by-name/ge/geteltorito/package.nix
index 51f042c097ed..f1e21e260a87 100644
--- a/pkgs/by-name/ge/geteltorito/package.nix
+++ b/pkgs/by-name/ge/geteltorito/package.nix
@@ -15,10 +15,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1gkbm9ahj2mgqrkrfpibzclsriqgsbsvjh19fr815vpd9f6snkxv";
   };
 
-  buildInputs = [
-    perl
-    ronn
-  ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ ronn ];
+
+  buildInputs = [ perl ];
 
   unpackCmd = "";
   dontBuild = true;
