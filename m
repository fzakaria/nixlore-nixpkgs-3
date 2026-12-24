From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] qui: strip the symbol table
Date: Thu, 24 Dec 2026 09:40:54 +0000
Message-ID: <606832.patch.fe9d35ccf765@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/fe9d35ccf765975d80f42b1385987ad45b36a593
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094054.OUk3XpsMZBVGxliztVSyxTxD1ACz58Ta4EeIfOL9hB0@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 235b7774cc4f508fb8faaae06747e9fc50ff3376)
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
 
