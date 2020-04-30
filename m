From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tomoki1207.pdf: init at 0.6.0
Date: Thu, 30 Apr 2020 11:44:53 +0000
Message-ID: <86399.patch.97b316bbdcfd@nixpkgs.nixlore.dev>
In-Reply-To: <86399@nixpkgs.nixlore.dev>
References: <86399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86399/commits/97b316bbdcfd241ac4cac5d1362a6afeb2d656d7
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Display pdf file in VSCode.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..7ce88d35d05c 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -192,5 +192,17 @@ in
 
   llvm-org.lldb-vscode = llvmPackages_8.lldb;
 
+  tomoki1207.pdf = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "pdf";
+      publisher = "tomoki1207";
+      version = "0.6.0";
+      sha256 = "0cb7p23h5qrjpgcn22sg09llldxr0vmqjz38sv4ryqm9yjpzx6m9";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   WakaTime.vscode-wakatime = callPackage ./wakatime {};
 }
