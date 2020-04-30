From: "Roman Firment" <romanfirment@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.DavidAnson.vscode-markdownlint: init at 0.35.1
Date: Thu, 30 Apr 2020 10:30:45 +0000
Message-ID: <86390.patch.4312fa5a4ac8@nixpkgs.nixlore.dev>
In-Reply-To: <86390@nixpkgs.nixlore.dev>
References: <86390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86390/commits/4312fa5a4ac818600277ad5084d50879c1ae6c49
X-GitHub-Login: firmero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Markdown linting and style checking for Visual Studio Code.
---
 pkgs/misc/vscode-extensions/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
index 433371e079e0..104b788eafc4 100644
--- a/pkgs/misc/vscode-extensions/default.nix
+++ b/pkgs/misc/vscode-extensions/default.nix
@@ -48,6 +48,18 @@ in
     };
   };
 
+  DavidAnson.vscode-markdownlint = buildVscodeMarketplaceExtension {
+    mktplcRef = {
+      name = "vscode-markdownlint";
+      publisher = "DavidAnson";
+      version = "0.35.1";
+      sha256 = "1hb0wkdqzpy2g1vf2aahrjw4xhshfs35xnd76px4a5y4gsy9sqlm";
+    };
+    meta = {
+      license = stdenv.lib.licenses.mit;
+    };
+  };
+
   formulahendry.auto-close-tag = buildVscodeMarketplaceExtension {
     mktplcRef = {
       name = "auto-close-tag";
