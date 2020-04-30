From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.cschlosser.doxdocgen: init at 0.6.0
Date: Thu, 30 Apr 2020 09:37:20 +0000
Message-ID: <86383.patch.5c6f46445ba1@nixpkgs.nixlore.dev>
In-Reply-To: <86383@nixpkgs.nixlore.dev>
References: <86383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86383/commits/5c6f46445ba13767becf8ffbf89e9c70c76ed272
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generate Doxygen Comments in VS Code.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..3f3a5aef9e36 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -48,6 +48,18 @@ in
     };
   };
 
+  cschlosser.doxdocgen = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "doxdocgen";
+      publisher = "cschlosser";
+      version = "0.6.0";
+      sha256 = "sha256:1agnhl6qkdzf4gvd5mp8mmxday6vqrj7df86xa0b2jfj4h9zsgd9";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "auto-close-tag";
