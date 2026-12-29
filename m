From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] xcode-install: add meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:18 +0000
Message-ID: <608806.patch.088ecd7ae515@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/088ecd7ae515a3ea7f33d9de6b2f6ef51a632780
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/xc/xcode-install/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xc/xcode-install/package.nix b/pkgs/by-name/xc/xcode-install/package.nix
index 04aeb82b1b11..7820e5bd7d04 100644
--- a/pkgs/by-name/xc/xcode-install/package.nix
+++ b/pkgs/by-name/xc/xcode-install/package.nix
@@ -12,6 +12,7 @@ bundlerApp {
   passthru.updateScript = bundlerUpdateScript "xcode-install";
 
   meta = {
+    mainProgram = "xcversion";
     description = "Install and update your Xcodes automatically";
     homepage = "https://github.com/xcpretty/xcode-install";
     platforms = lib.platforms.unix;
