From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readeck: enable structuredAttrs
Date: Tue, 22 Dec 2026 00:24:02 +0000
Message-ID: <605781.patch.323934f8717a@nixpkgs.nixlore.dev>
In-Reply-To: <605781@nixpkgs.nixlore.dev>
References: <605781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605781/commits/323934f8717adb0ff35a49630c2d789bd076742f
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readeck/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/readeck/package.nix b/pkgs/by-name/re/readeck/package.nix
index ed37121b1f0d..7e63eb3db364 100644
--- a/pkgs/by-name/re/readeck/package.nix
+++ b/pkgs/by-name/re/readeck/package.nix
@@ -79,6 +79,8 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Web application that lets you save the readable content of web pages you want to keep forever";
     mainProgram = "readeck";
