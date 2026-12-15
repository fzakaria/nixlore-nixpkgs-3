From: "Jerryx0709" <hujerryx77@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vinegar: remove unused substitution
Date: Tue, 15 Dec 2026 17:44:17 +0000
Message-ID: <602877.patch.431ceeaa0225@nixpkgs.nixlore.dev>
In-Reply-To: <602877@nixpkgs.nixlore.dev>
References: <602877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602877/commits/431ceeaa0225c609359777099255aec73d282876
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index b7040d777b4f..67923fd8a192 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -127,7 +127,6 @@ buildGoModule (finalAttrs: {
   ];
 
   postPatch = ''
-    substituteInPlace Makefile --replace-fail 'gtk-update-icon-cache' '${lib.getExe' gtk4 "gtk4-update-icon-cache"}'
     substituteInPlace internal/config/config.go \
       --replace-fail 'cfg.Studio.WineRoot = dirs.WinePath' 'cfg.Studio.WineRoot = "${wine}"'
   '';
