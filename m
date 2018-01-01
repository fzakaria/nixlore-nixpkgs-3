From: "Ruben Astudillo" <ruben.astud@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hakuneko: mark as broken
Date: Mon, 01 Jan 2018 06:47:57 +0000
Message-ID: <33264.patch.9086a05a8837@nixpkgs.nixlore.dev>
In-Reply-To: <33264@nixpkgs.nixlore.dev>
References: <33264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33264/commits/9086a05a88378b0871268f8d279c6f3d93e2aff0
X-GitHub-Login: RubenAstudillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This project was abandoned upstream in favor a new project based on
electron. This version builds yet the code doesn't work with most
providers, so it is practically broken.
---
 pkgs/tools/misc/hakuneko/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/misc/hakuneko/default.nix b/pkgs/tools/misc/hakuneko/default.nix
index e50df02a1189..be5e1371cd45 100644
--- a/pkgs/tools/misc/hakuneko/default.nix
+++ b/pkgs/tools/misc/hakuneko/default.nix
@@ -21,5 +21,8 @@ stdenv.mkDerivation rec {
     homepage = https://sourceforge.net/projects/hakuneko/;
     license = stdenv.lib.licenses.mit;
     platforms = stdenv.lib.platforms.linux;
+
+    # This project was abandoned upstream.
+    broken = true;
   };
 }
