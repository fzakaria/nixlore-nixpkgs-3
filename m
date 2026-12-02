From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] signal-backup-deduplicator: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:13 +0000
Message-ID: <596451.patch.d061215b447f@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/d061215b447f7e679acad0cd1f747c27f8ba79fc
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/si/signal-backup-deduplicator/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/si/signal-backup-deduplicator/package.nix b/pkgs/by-name/si/signal-backup-deduplicator/package.nix
index b4d496a8c88f..d608445ea0fc 100644
--- a/pkgs/by-name/si/signal-backup-deduplicator/package.nix
+++ b/pkgs/by-name/si/signal-backup-deduplicator/package.nix
@@ -35,7 +35,5 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "signal_backup_deduplicate";
     platforms = lib.platforms.all;
-    # ld: symbol(s) not found for architecture ...
-    broken = stdenv.hostPlatform.isDarwin;
   };
 }
