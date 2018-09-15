From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ios-depoy: Add missing rsync dep
Date: Sat, 15 Sep 2018 18:50:02 +0000
Message-ID: <46713.patch.1ad73bb3ca17@nixpkgs.nixlore.dev>
In-Reply-To: <46713@nixpkgs.nixlore.dev>
References: <46713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46713/commits/1ad73bb3ca17bfae1a017db3af3552c42bd31aa0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v8.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/node-packages/default-v8.nix b/pkgs/development/node-packages/default-v8.nix
index 3b7182e27b37..4eb22d5cbc38 100644
--- a/pkgs/development/node-packages/default-v8.nix
+++ b/pkgs/development/node-packages/default-v8.nix
@@ -27,14 +27,15 @@ nodePackages // {
     '';
   };
 
-  ios-deploy = nodePackages.ios-deploy.override {
+  ios-deploy = nodePackages.ios-deploy.override (drv: {
+    nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.buildPackages.rsync ];
     preRebuild = ''
       LD=$CC
       tmp=$(mktemp -d)
       ln -s /usr/bin/xcodebuild $tmp
       export PATH="$PATH:$tmp"
     '';
-  };
+  });
 
   fast-cli = nodePackages."fast-cli-1.x".override {
     preRebuild = ''
