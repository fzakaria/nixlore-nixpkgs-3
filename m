From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] vapoursynth-mvtools: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 13:18:53 +0000
Message-ID: <605529.patch.28c60a461ee5@nixpkgs.nixlore.dev>
In-Reply-To: <605529@nixpkgs.nixlore.dev>
References: <605529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605529/commits/28c60a461ee5725b647a07c587a829ad5f89abf1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/va/vapoursynth-mvtools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/va/vapoursynth-mvtools/package.nix b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
index 4aa424120832..a60e75eb59b6 100644
--- a/pkgs/by-name/va/vapoursynth-mvtools/package.nix
+++ b/pkgs/by-name/va/vapoursynth-mvtools/package.nix
@@ -20,12 +20,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-bEifU1PPNOBr6o9D6DGIzTaG4xjygBxkQYnZxd/4SwQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
+    nasm
   ];
   buildInputs = [
-    nasm
     vapoursynth
     fftwFloat
   ];
