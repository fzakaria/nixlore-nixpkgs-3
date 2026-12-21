From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] tambura: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:24:20 +0000
Message-ID: <605491.patch.1cc1051bfbf4@nixpkgs.nixlore.dev>
In-Reply-To: <605491@nixpkgs.nixlore.dev>
References: <605491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605491/commits/1cc1051bfbf4425034f631d047fcd9be21e1f4da
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ta/tambura/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tambura/package.nix b/pkgs/by-name/ta/tambura/package.nix
index 60838377e9a8..917ca8074fa4 100644
--- a/pkgs/by-name/ta/tambura/package.nix
+++ b/pkgs/by-name/ta/tambura/package.nix
@@ -16,7 +16,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1w80cmiyzca1wirf5gypg3hcix1ky777id8wnd3k92mn1jf4a24y";
   };
 
-  buildInputs = [
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
     faust2jaqt
     faust2lv2
   ];
