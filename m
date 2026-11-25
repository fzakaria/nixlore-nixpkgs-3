From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] dnscrypt-proxy: remove unneeded with
Date: Wed, 25 Nov 2026 23:34:13 +0000
Message-ID: <593341.patch.16f525f7a24f@nixpkgs.nixlore.dev>
In-Reply-To: <593341@nixpkgs.nixlore.dev>
References: <593341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593341/commits/16f525f7a24f633fb315417723681069d3edb8aa
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dnscrypt-proxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dn/dnscrypt-proxy/package.nix b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
index 6da3c283aaed..770d98820489 100644
--- a/pkgs/by-name/dn/dnscrypt-proxy/package.nix
+++ b/pkgs/by-name/dn/dnscrypt-proxy/package.nix
@@ -46,6 +46,6 @@ buildGoModule (finalAttrs: {
       waynr
     ];
     mainProgram = "dnscrypt-proxy";
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.unix;
   };
 })
