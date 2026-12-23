From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/47] pint: fix appending to ldflags array
Date: Wed, 23 Dec 2026 17:30:20 +0000
Message-ID: <606552.patch.4ceed82cba14@nixpkgs.nixlore.dev>
In-Reply-To: <606552@nixpkgs.nixlore.dev>
References: <606552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606552/commits/4ceed82cba1489e3518dc71edec05b3fde5b6960
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pint/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pint/package.nix b/pkgs/by-name/pi/pint/package.nix
index 1a0962ddbfbf..ae160918a193 100644
--- a/pkgs/by-name/pi/pint/package.nix
+++ b/pkgs/by-name/pi/pint/package.nix
@@ -46,7 +46,7 @@ buildGoModule (finalAttrs: {
   ];
 
   preBuild = ''
-    ldflags+=" -X main.commit=$(cat COMMIT)"
+    ldflags+=("-X main.commit=$(cat COMMIT)")
   '';
 
   nativeCheckInputs = [
