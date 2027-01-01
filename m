From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bark-server: fix commitID ldflag
Date: Fri, 01 Jan 2027 03:24:56 +0000
Message-ID: <610035.patch.e166b077597c@nixpkgs.nixlore.dev>
In-Reply-To: <610035@nixpkgs.nixlore.dev>
References: <610035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610035/commits/e166b077597ce043713591b4390e8679b42c6b74
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bark-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bark-server/package.nix b/pkgs/by-name/ba/bark-server/package.nix
index f428dee7f03d..a7d0dcb8e22f 100644
--- a/pkgs/by-name/ba/bark-server/package.nix
+++ b/pkgs/by-name/ba/bark-server/package.nix
@@ -37,7 +37,7 @@ buildGoModule (finalAttrs: {
 
   preBuild = ''
     ldflags+=("-X \"main.buildDate=$(<SOURCE_DATE_EPOCH)\"")
-    ldflags+=("-X main.commitID==$(<COMMIT)")
+    ldflags+=("-X main.commitID=$(<COMMIT)")
   '';
 
   # All tests require network
