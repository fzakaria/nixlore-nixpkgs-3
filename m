From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] qui: skip the case-folding orphanscan test on darwin
Date: Thu, 24 Dec 2026 09:41:05 +0000
Message-ID: <606832.patch.58396e3250bc@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/58396e3250bcfa285200a0af054325bb9098d4d9
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094105.sD7Hv0HNxo_9fET-PZm6Hyh87HXgESHrlM_fQMCTv-E@z>

Assisted-by: OpenCode (Claude Opus 5.5)
(cherry picked from commit 6292debe905713f19b236cd4d020109f21f0eebf)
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
