From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xnee: use --replace-fail
Date: Thu, 17 Dec 2026 14:37:45 +0000
Message-ID: <603796.patch.c855eef13bea@nixpkgs.nixlore.dev>
In-Reply-To: <603796@nixpkgs.nixlore.dev>
References: <603796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603796/commits/c855eef13beaa3b184192dfb340b03d4729b7b3f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/xn/xnee/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 5a2c371e5f8f..174fdbc951ae 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   # `gcc: error: CCC: No such file or directory` during the build.
   + ''
     substituteInPlace configure* \
-      --replace 'LIBSEMA="CCC"' 'LIBSEMA=""'
+      --replace-fail 'LIBSEMA="CCC"' 'LIBSEMA=""'
   '';
 
   strictDeps = true;
