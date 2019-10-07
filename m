From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodesPackages.insect: init at 5.4.0
Date: Mon, 07 Oct 2019 16:47:43 +0000
Message-ID: <70652.patch.c9d385ee327e@nixpkgs.nixlore.dev>
In-Reply-To: <70652@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652/commits/c9d385ee327e74841498549971e82bcf6d7b64b4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a calculator that understands units (online demo at https://insect.sh/)
---
 pkgs/development/node-packages/default-v10.nix        | 4 ++++
 pkgs/development/node-packages/node-packages-v10.json | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/node-packages/default-v10.nix b/pkgs/development/node-packages/default-v10.nix
index f79696207d3d..dd1597c96055 100644
--- a/pkgs/development/node-packages/default-v10.nix
+++ b/pkgs/development/node-packages/default-v10.nix
@@ -35,6 +35,10 @@ nodePackages // {
     name = "bitwarden-cli-${drv.version}";
   });
 
+  insect = nodePackages.insect.override {
+    nativeBuildInputs = [ pkgs.psc-package pkgs.purescript nodePackages.pulp ];
+  };
+
   ios-deploy = nodePackages.ios-deploy.override (drv: {
     nativeBuildInputs = drv.nativeBuildInputs or [] ++ [ pkgs.buildPackages.rsync ];
     preRebuild = ''
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
index d5f7b95ab978..c157fd5482a3 100644
--- a/pkgs/development/node-packages/node-packages-v10.json
+++ b/pkgs/development/node-packages/node-packages-v10.json
@@ -54,6 +54,7 @@
 , "hueadm"
 , "imapnotify"
 , "indium"
+, "insect"
 , "ionic"
 , "ios-deploy"
 , { "iosevka-build-deps": "../../data/fonts/iosevka" }
