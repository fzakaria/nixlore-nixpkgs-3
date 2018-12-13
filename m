From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] thelounge: init node package at v3.0.1
Date: Thu, 13 Dec 2018 15:47:28 +0000
Message-ID: <51947.patch.a37b32bc8fcb@nixpkgs.nixlore.dev>
In-Reply-To: <51947@nixpkgs.nixlore.dev>
References: <51947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51947/commits/a37b32bc8fcb0bf736057479599300fb1c6bd73b
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/default-v10.nix        | 4 ++++
 pkgs/development/node-packages/node-packages-v10.json | 1 +
 pkgs/top-level/all-packages.nix                       | 2 ++
 3 files changed, 7 insertions(+)

diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
index b7c5859708e3..df3a07b26e8b 100644
--- a/pkgs/development/node-packages/default-v10.nix
+++ b/pkgs/development/node-packages/default-v10.nix
@@ -125,4 +125,8 @@ nodePackages // {
       nodePackages.node-pre-gyp
     ];
   };
+
+  thelounge = nodePackages.thelounge.override {
+    buildInputs = [ nodePackages.node-pre-gyp ];
+  };
 }
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index 8ca43faed788..14012438bc1e 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -127,6 +127,7 @@
 , "textlint-rule-terminology"
 , "textlint-rule-unexpanded-acronym"
 , "textlint-rule-write-good"
+, "thelounge"
 , "three"
 , "tiddlywiki"
 , "triton"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df983bb971b3..73bd93024c4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6262,6 +6262,8 @@ in
 
   theharvester = callPackage ../tools/security/theharvester { };
 
+  inherit (nodePackages) thelounge;
+
   thefuck = python3Packages.callPackage ../tools/misc/thefuck { };
 
   thin-provisioning-tools = callPackage ../tools/misc/thin-provisioning-tools {  };
