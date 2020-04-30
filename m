From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.donjayamanne.githistory: init at 0.6.5
Date: Thu, 30 Apr 2020 10:43:19 +0000
Message-ID: <86392.patch.c06d013ea97b@nixpkgs.nixlore.dev>
In-Reply-To: <86392@nixpkgs.nixlore.dev>
References: <86392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86392/commits/c06d013ea97bf66b072093b6464fb032714c6fbd
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

View git log, file history, compare branches or commits.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..42ccd0ff40d6 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -48,6 +48,18 @@ in
     };
   };
 
+  donjayamanne.githistory = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "githistory";
+      publisher = "donjayamanne";
+      version = "0.6.5";
+      sha256 = "0v6f8mkdwm6c0ypjhra22iv5fmmjpdc8fnja70zjkvbgxb48cd2s";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "auto-close-tag";
