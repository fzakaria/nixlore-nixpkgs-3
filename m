From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ionutvmi.path-autocomplete: init at 1.13.6
Date: Thu, 30 Apr 2020 11:09:02 +0000
Message-ID: <86394.patch.3f00f881e9a1@nixpkgs.nixlore.dev>
In-Reply-To: <86394@nixpkgs.nixlore.dev>
References: <86394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86394/commits/3f00f881e9a1b5b1f78a0f344d227a0948503b75
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides path completion for visual studio code.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..801ed32f238a 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -60,6 +60,18 @@ in
     };
   };
 
+  ionutvmi.path-autocomplete = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "path-autocomplete";
+      publisher = "ionutvmi";
+      version = "1.13.6";
+      sha256 = "1iajr639c41j3zs7qcw6zr16spv1h99gyqsng3bbwla4dic6w0m9";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   james-yu.latex-workshop = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "latex-workshop";
