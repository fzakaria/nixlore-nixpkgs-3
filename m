From: "Robin Appelman" <robin@icewind.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nextcloud-notify_push: don't bundle ca certificates into binary
Date: Tue, 15 Dec 2026 14:53:02 +0000
Message-ID: <602800.patch.6a8679f022e1@nixpkgs.nixlore.dev>
In-Reply-To: <602800@nixpkgs.nixlore.dev>
References: <602800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602800/commits/6a8679f022e19fa3621b919234e71886261f5250
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nextcloud-notify_push/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ne/nextcloud-notify_push/package.nix b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
index 4437cd594807..e8cf369729d0 100644
--- a/pkgs/by-name/ne/nextcloud-notify_push/package.nix
+++ b/pkgs/by-name/ne/nextcloud-notify_push/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   aws-lc,
   sqlite,
+  cacert,
   fetchNextcloudApp,
 }:
 
@@ -36,6 +37,13 @@ rustPlatform.buildRustPackage rec {
     sqlite
   ];
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
+  buildNoDefaultFeatures = true;
+  buildFeatures = [ "systemd" ];
+
   passthru = rec {
     app = fetchNextcloudApp {
       appName = "notify_push";
