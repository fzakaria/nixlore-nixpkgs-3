From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nautilus: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:08:37 +0000
Message-ID: <605482.patch.62cf9833598b@nixpkgs.nixlore.dev>
In-Reply-To: <605482@nixpkgs.nixlore.dev>
References: <605482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605482/commits/62cf9833598b43481b4e1cc27060d900a600cfee
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/na/nautilus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index aee80e18b6e7..9b6a65335ab8 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -78,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
