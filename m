From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/18] qui: skip the case-folding orphanscan test on darwin
Date: Mon, 21 Dec 2026 23:17:51 +0000
Message-ID: <605759.patch.6292debe9057@nixpkgs.nixlore.dev>
In-Reply-To: <605759@nixpkgs.nixlore.dev>
References: <605759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605759/commits/6292debe905713f19b236cd4d020109f21f0eebf
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/qu/qui/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 9a75ac104cff..b0e312e21539 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -52,6 +52,10 @@ buildGoModule (finalAttrs: {
         "TestCapabilityTableMatchesCaptures"
         "TestCategoryAndTagRulesMatchQBittorrent"
         "TestStatusRuleMatchesQBittorrent"
+      ]
+      # Creates a symlink differing only in case, which fails on case-insensitive filesystems
+      ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+        "TestExecuteScan_KeepsFilesOfAPeerBehindASymlink/local,_peer_spells_the_scan_root_in_another_case"
       ];
     in
     [ "-skip=^${lib.join "$|^" skippedTests}$" ];
