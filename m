From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.bbenoist.vscode-doxygen: init at 1.0.0
Date: Thu, 30 Apr 2020 09:02:47 +0000
Message-ID: <86380.patch.85f0efe997da@nixpkgs.nixlore.dev>
In-Reply-To: <86380@nixpkgs.nixlore.dev>
References: <86380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86380/commits/85f0efe997daa54fe35bf4845b824111c1eb0958
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doxygen language support for Visual Studio Code.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..1c1daa314681 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -24,6 +24,18 @@ in
     };
   };
 
+  bbenoist.Doxygen = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "Doxygen";
+      publisher = "bbenoist";
+      version = "1.0.0";
+      sha256 = "0kclb60mnaj3c5lmpwmhkbnx4g8gr4wy66lkcklkwm555nkgw48n";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   bbenoist.Nix = buildVscodeMarketplaceExtension {
     mktplcRef = {
         name = "Nix";
