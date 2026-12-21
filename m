From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] qui: strip the symbol table
Date: Mon, 21 Dec 2026 23:17:40 +0000
Message-ID: <605759.patch.235b7774cc4f@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/235b7774cc4f508fb8faaae06747e9fc50ff3376
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221231740.LCztyu4N1SEE9OEjGSL8RELMKiNZQhDoYu_lQwUc64E@z>

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 18851f59421b..43bfcd8441c7 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -68,6 +68,7 @@ buildGo127Module (finalAttrs: {
   ];
 
   ldflags = [
+    "-s"
     "-X github.com/autobrr/qui/internal/buildinfo.Version=${finalAttrs.version}"
   ];
 
