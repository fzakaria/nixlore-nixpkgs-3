From: "ivann" <ivann@0xf.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] rutorrent: set profilePath to an absolute path
Date: Mon, 20 Apr 2020 14:12:19 +0000
Message-ID: <85613.patch.59c84b9f9020@nixpkgs.nixlore.dev>
In-Reply-To: <85613@nixpkgs.nixlore.dev>
References: <85613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85613/commits/59c84b9f9020c3b40d8cc3eedb28f8dd8152c159
X-GitHub-Login: iv-nn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/rutorrent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index 419054774739..6a0fac41c0cd 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -169,7 +169,7 @@ in {
                   "localhost",
                 );
 
-                $profilePath = '../share';		// Path to user profiles
+                $profilePath = '${cfg.dataDir}/share';		// Path to user profiles
                 $profileMask = 0770;			// Mask for files and directory creation in user profiles.
                 // Both Webserver and rtorrent users must have read-write access to it.
                 // For example, if Webserver and rtorrent users are in the same group then the value may be 0770.
