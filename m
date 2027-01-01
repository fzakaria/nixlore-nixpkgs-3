From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: 1.40.0 -> 1.41.0
Date: Fri, 01 Jan 2027 21:29:19 +0000
Message-ID: <610300.patch.dd110c271ca8@nixpkgs.nixlore.dev>
In-Reply-To: <610300@nixpkgs.nixlore.dev>
References: <610300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610300/commits/dd110c271ca89acef5d16d29bf7ba0498cf61c70
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/qui/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 506b6275dbd8..b11382c180c7 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -18,15 +18,15 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "qui";
-  version = "1.40.0";
+  version = "1.41.0";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bybE2vD3jQovqzqtSsBGr1Mu4jaj/KfZh+3WS4APAzs=";
+    hash = "sha256-miVcC1QOrMwpH3N2fV8g7u3k1uWI830wuDs7wTSKiWg=";
   };
 
-  vendorHash = "sha256-K7JiV/R0RENiT7wcMLF5QiLUdGd1RxmYkfnOy9zcXJk=";
+  vendorHash = "sha256-0fVQiyNjoMp5C7fDATZTfae6m78cLykEyXNbgAypfwA=";
 
   preBuild = ''
     cp -rT ${finalAttrs.passthru.web} web/dist
@@ -52,10 +52,6 @@ buildGoModule (finalAttrs: {
         "TestCapabilityTableMatchesCaptures"
         "TestCategoryAndTagRulesMatchQBittorrent"
         "TestStatusRuleMatchesQBittorrent"
-      ]
-      # Creates a symlink differing only in case, which fails on case-insensitive filesystems
-      ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
-        "TestExecuteScan_KeepsFilesOfAPeerBehindASymlink/local,_peer_spells_the_scan_root_in_another_case"
       ];
     in
     [ "-skip=^${lib.join "$|^" skippedTests}$" ];
