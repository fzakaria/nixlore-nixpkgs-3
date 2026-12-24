From: "felix" <in@0x23.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cbmbasic: fix build on darwin
Date: Thu, 24 Dec 2026 13:00:52 +0000
Message-ID: <606909.patch.e860e4521f17@nixpkgs.nixlore.dev>
In-Reply-To: <606909@nixpkgs.nixlore.dev>
References: <606909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606909/commits/e860e4521f178fb400b24d655876ad9da8691ed8
X-GitHub-Login: soupdiver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/cb/cbmbasic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cb/cbmbasic/package.nix b/pkgs/by-name/cb/cbmbasic/package.nix
index f6019dae8d97..72977eb623ff 100644
--- a/pkgs/by-name/cb/cbmbasic/package.nix
+++ b/pkgs/by-name/cb/cbmbasic/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace cbmbasic.c \
-      --replace-fail "typedef unsigned char bool;" ""
+      --replace-fail "typedef unsigned char bool;" "#include <stdbool.h>"
   '';
 
   installPhase = ''
