From: "Peter Romfeld" <peter.romfeld.hk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add myself as maintainer
Date: Wed, 04 Oct 2017 07:40:44 +0000
Message-ID: <30074.patch.a9394e68a69e@nixpkgs.nixlore.dev>
In-Reply-To: <30074@nixpkgs.nixlore.dev>
References: <30074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30074/commits/a9394e68a69e523edf760c1ae01a6ffb6c4dbdc1
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                   | 1 +
 pkgs/tools/admin/fastlane/default.nix | 4 +++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 437fb0744025..d65bd719d81e 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -457,6 +457,7 @@
   periklis = "theopompos@gmail.com";
   pesterhazy = "Paulus Esterhazy <pesterhazy@gmail.com>";
   peterhoeg = "Peter Hoeg <peter@hoeg.com>";
+  peterromfeldhk = "Peter Romfeld <peter.romfeld.hk@gmail.com>";
   peti = "Peter Simons <simons@cryp.to>";
   philandstuff = "Philip Potter <philip.g.potter@gmail.com>";
   phile314 = "Philipp Hausmann <nix@314.ch>";
diff --git a/pkgs/tools/admin/fastlane/default.nix b/pkgs/tools/admin/fastlane/default.nix
index 034ae0a9bf1e..c4810e3b51e7 100644
--- a/pkgs/tools/admin/fastlane/default.nix
+++ b/pkgs/tools/admin/fastlane/default.nix
@@ -9,6 +9,8 @@ bundlerEnv rec {
     description = "fastlane is a tool for iOS and Android developers to automate tedious tasks like generating screenshots, dealing with provisioning profiles, and releasing your application.";
     homepage    = https://github.com/fastlane/fastlane;
     license     = licenses.mit;
-    platforms   = with platforms; linux ++ darwin;
+    maintainers = with maintainers; [
+      peterromfeldhk
+    ];
   };
 }
