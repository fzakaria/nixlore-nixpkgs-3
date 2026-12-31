From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridline: enable on aarch64-linux
Date: Thu, 31 Dec 2026 16:07:15 +0000
Message-ID: <609882.patch.05ec43d6774c@nixpkgs.nixlore.dev>
In-Reply-To: <609882@nixpkgs.nixlore.dev>
References: <609882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609882/commits/05ec43d6774c30c1f9ab91450ad871e7494b5e52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridline/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/gridline/package.nix b/pkgs/by-name/gr/gridline/package.nix
index 1f212d7c6ee6..32ef65a1ff33 100644
--- a/pkgs/by-name/gr/gridline/package.nix
+++ b/pkgs/by-name/gr/gridline/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Free open source music workstation built around the grid";
     homepage = "https://github.com/lolitemaultes/Gridline";
     license = lib.licenses.gpl3Only;
-    platforms = [ "x86_64-linux" ];
+    platforms = lib.platforms.linux;
     mainProgram = "gridline-app";
     maintainers = with lib.maintainers; [ aln730 ];
   };
